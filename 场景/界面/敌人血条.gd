extends Control

@onready var 敌人血量表: ProgressBar = $敌人血量表
var 相机: Camera3D
var 敌人管理器: Node3D

var 血条池: Array[ProgressBar] = []
const 池索引: int = 8
const 显示距离平方: float = 625.0


func 设置对象(新敌人管理器: Node3D, 新相机: Camera3D) -> void:
	相机 = 新相机
	敌人管理器 = 新敌人管理器

func _ready() -> void:
	敌人血量表.visible = false
	for i in 池索引:
		var 血条: ProgressBar = 敌人血量表.duplicate()
		血条.visible = false
		add_child(血条)
		血条池.append(血条)

func _process(_delta: float) -> void:
	var 序号: int = 0
	for 敌人: CharacterBody3D in 敌人管理器.活跃敌人:
		if 序号 == 池索引:
			break
		if 相机.is_position_behind(敌人.global_position) or 相机.global_position.distance_squared_to(敌人.global_position) > 显示距离平方:
			continue
		var 血条: ProgressBar = 血条池[序号]
		血条.max_value = 敌人管理器.最大血量[敌人]
		血条.value = 敌人管理器.当前血量[敌人]
		血条.position = 相机.unproject_position(敌人.global_position + Vector3(0, 1.75, 0)) - 血条.size * 0.5
		血条.visible = true
		序号 += 1
	for i in range(序号, 池索引):
		血条池[i].visible = false
