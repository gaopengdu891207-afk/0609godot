extends Node3D

## =======================生命周期===============================
func _ready() -> void:
	流程.主菜单页面()
	流程.游戏开始.connect(开始游戏)

## ==========================内部逻辑===============================
func 开始游戏() -> void:
	文件.卸载("主菜单")
	加载组件(流程.所选地图,"玩家", "敌人管理器")

func 加载组件(新地图: String, 玩家: String, 敌人管理器: String) -> void:
	
	var 当前地图: Node3D = 文件.挂载(新地图, self) as Node3D
	var 当前玩家: CharacterBody3D = 文件.挂载(玩家, self) as CharacterBody3D
	var 当前敌人: Node3D = 文件.挂载(敌人管理器, self) as Node3D
	var 游戏界面: Control = 文件.挂载("游戏界面", UI.get_node("HUD")) as Control
	
	var 玩家出生点: Marker3D = 当前地图.get_node("出生地/玩家出生点")
	当前玩家.global_transform = 玩家出生点.global_transform
	
	当前玩家.设置对象(当前敌人)
	当前玩家.设置准心(游戏界面.get_node("玩家准心"))
	当前敌人.设置对象(当前玩家, 当前地图)
	
	var 武器显示: TextureRect = 游戏界面.get_node("武器显示")
	武器显示.texture = 当前玩家.get_node("武器视口").get_texture()
	
	var 小地图: Control = 游戏界面.get_node("小地图")
	小地图.设置对象(当前玩家, 当前敌人)
	
	var 敌人血条 = 游戏界面.get_node("敌人血条")
	敌人血条.设置对象(当前敌人, 当前玩家.get_node("FP视角"))
	
	var 玩家血条 = 游戏界面.get_node("玩家血条")
	玩家血条.设置对象(当前玩家)
	
