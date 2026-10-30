extends Control

@onready var 玩家血量表: ProgressBar = $玩家血量表
@onready var 玩家血量比: Label = $玩家血量比

var 玩家: CharacterBody3D 

## =======================对外接口===============================
func 设置对象(新玩家: CharacterBody3D) -> void:
	玩家 = 新玩家

## =======================生命周期===============================
func _process(_delta: float) -> void:
	玩家血量表.max_value = 玩家.最大生命值
	玩家血量表.value = 玩家.当前生命值
	玩家血量比.text = "%d / %d" % [玩家.当前生命值, 玩家.最大生命值]
