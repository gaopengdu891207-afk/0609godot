extends Node

## 文件加载器，设为全局自动加载，处理所有文件的操作，比如文件


const 文件注册表: Dictionary[String,String]= {
	"主菜单":   "uid://b6qhbp7n2pbtr", # 主菜单
	"暂停菜单": "uid://dn8so43bh73oo", # 暂停菜单
	"装配":     "uid://414gtc4q7g7w",
	"地图1":    "uid://b33n1nsea2g1k",
	"地图2":    "uid://bc4kc0cvdba85",
	"玩家":     "uid://sqyrsnq1kku5",
	"手臂挂点": "uid://b7o2b72n8l1qw",
	"敌人管理器":  "uid://chv4micwtyhvu",
	"敌_甲":    "uid://660rfm8ghd6s",
	"敌_已":    "uid://cq2bwovws1lwk",
	"游戏界面":  "uid://cy1xpo2rvl3oi",
}

var 实例: Dictionary = {}    # 键名 → 已挂载的 Node（追踪所有被 instantiate + add_child 的场景）


# 加载：把文件加载入内存
func 加载(键名: String) -> Resource:
	var 资源: Resource = load(文件注册表.get(键名))
	return 资源

# 地址：返回注册表里的文件真实地址
func 地址(键名: String) -> String:
	return 文件注册表.get(键名)

# 挂载：把文件加入场景树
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
