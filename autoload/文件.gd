extends Node

const 文件注册表 := {
	"主菜单":   "res://scenes/界面/主菜单.tscn",
	"暂停菜单": "res://scenes/界面/暂停菜单.tscn",
	"装配":     "res://scenes/装配.tscn",
	"地图1":    "res://scenes/地图/地图1.tscn",
	"地图2":    "res://scenes/地图/地图2.tscn",
	"玩家":     "res://scenes/玩家/玩家.tscn",
	"敌人管理器":  "res://scenes/敌人/敌人管理器.tscn",
	"敌_甲":    "res://scenes/敌人/敌_甲.tscn",
	"敌_已":    "res://scenes/敌人/敌_已.tscn",
	"游戏界面":  "res://scenes/界面/游戏界面.tscn",
}

var 实例: Dictionary = {}    # 键名 → 已挂载的 Node（追踪所有被 instantiate + add_child 的场景）


func 加载(键名: String) -> Resource:
	var 资源: Resource = load(文件注册表.get(键名))
	return 资源

func 地址(键名: String) -> String:
	return 文件注册表.get(键名)

func 挂载(键名: String, 父节点: Node) -> Node:
	if 实例.has(键名):
		卸载(键名)
	var 节点: Node = (加载(键名) as PackedScene).instantiate()
	父节点.add_child(节点)
	实例[键名] = 节点
	return 节点

func 卸载(键名: String) -> void:
	if not 实例.has(键名):
		return
	实例[键名].queue_free()
	实例.erase(键名)

func 卸载所有() -> void:
	for 键名: String in 实例.keys():
		卸载(键名)
	实例.clear()
