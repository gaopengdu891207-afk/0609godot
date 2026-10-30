extends Node3D

# 全局属性
@export var 敌人配置表: Dictionary[String, Resource] = {}
var 活跃敌人: Array[CharacterBody3D] = []
var 敌人位置表: Dictionary = {}
var 最大血量: Dictionary = {}
var 当前血量: Dictionary = {}
var 敌人速度: Dictionary = {}
var 导航代理表: Dictionary = {}

# 场景属性
var 攻击计时: Dictionary = {}
@export_range(0.2, 5.0, 0.1) var 攻击间隔: float = 1.0
var 玩家: CharacterBody3D 
var 敌人已空: bool = false
var 目标更新计时: float = 0.0


## =======================对外接口==================================
func 设置对象(新玩家: CharacterBody3D, 当前地图: Node3D):
	for i in 活跃敌人:
		敌人消灭(i)
	活跃敌人.clear()
	玩家 = 新玩家
	放敌入图(当前地图)

## =======================生命周期===============================
func _physics_process(delta: float) -> void:
	目标更新计时 += delta
	if 目标更新计时 >= 0.2:
		目标更新计时 = 0.0
	
	敌人追踪(玩家, delta)
## =======================内部逻辑================================
func 放敌入图(当前地图: Node3D)-> void:
	var 敌人出生点: Node3D = 当前地图.get_node("出生地/敌人出生点")
	for 敌种: Node in 敌人出生点.get_children():
		for 出生点: Marker3D in 敌种.get_children():
			var 新敌人: CharacterBody3D = 敌人配置表.get(敌种.name).敌人场景.instantiate()
			var 血量上限: int = 敌人配置表.get(敌种.name).最大血量
			var 运动速度: float = 敌人配置表.get(敌种.name).移动速度
			
			add_child(新敌人)
			活跃敌人.append(新敌人)
			新敌人.global_transform = 出生点.global_transform  #位置
			
			导航代理表[新敌人] = 新敌人.get_node("导航代理")
			导航代理表[新敌人].target_position = 玩家.global_position  #代理
			
			最大血量[新敌人] = 血量上限
			当前血量[新敌人] = 血量上限
			
			敌人速度[新敌人] = 运动速度

func 敌人追踪(新玩家: CharacterBody3D, delta: float) -> void:
	for 敌人: CharacterBody3D in 活跃敌人:
		if not 敌人.is_on_floor():
			敌人.velocity.y -= ProjectSettings.get_setting("physics/3d/default_gravity") * delta
		
		var 导航代理: NavigationAgent3D = 导航代理表.get(敌人)
		if 目标更新计时 == 0.0 and NavigationServer3D.map_get_iteration_id(导航代理.get_navigation_map()):
			导航代理.target_position = 新玩家.global_position
		
		var 速度: float = 敌人速度[敌人]
		if 导航代理.is_navigation_finished():
			敌人.velocity.x = 0.0
			敌人.velocity.z = 0.0
		else:
			var 方向: Vector3 = 敌人.global_position.direction_to(导航代理.get_next_path_position())
			方向.y = 0.0
			方向 = 方向.normalized()
			敌人.velocity.x = 方向.x * 速度
			敌人.velocity.z = 方向.z * 速度
		敌人.move_and_slide()
		
		敌人位置表[敌人] = 敌人.global_position
		
		攻击计时[敌人] = 攻击计时.get(敌人, 0.0) - delta
		if 敌人.global_position.distance_to(新玩家.global_position) <= 1.2 and 攻击计时[敌人] <= 0.0:
			攻击计时[敌人] = 攻击间隔
			新玩家.受到伤害(5)

func 敌人受伤(敌人: CharacterBody3D, 伤害值: int) -> void:
	当前血量[敌人] = max(当前血量[敌人] - 伤害值, 0)
	
	if 当前血量[敌人] == 0:
		敌人消灭(敌人)
		活跃敌人.erase(敌人)
		#当前血量.erase(敌人)
		#最大血量.erase(敌人)
		#活跃敌人.erase(敌人)
		#敌人位置表.erase(敌人)
		#敌人速度.erase(敌人)
		#导航代理表.erase(敌人)
		#攻击计时.erase(敌人)
		#敌人.queue_free()
		if 活跃敌人.is_empty():
			敌人已空 = true
			UI.get_node("弹出层").显示游戏结果("成功")
func 敌人消灭(敌人: CharacterBody3D) -> void:
	当前血量.erase(敌人)
	最大血量.erase(敌人)
	敌人位置表.erase(敌人)
	敌人速度.erase(敌人)
	导航代理表.erase(敌人)
	攻击计时.erase(敌人)
	#活跃敌人.erase(敌人)
	敌人.queue_free()

	
