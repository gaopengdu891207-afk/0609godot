extends Control

@onready var 继续游戏: Button = $暂停列表/继续游戏
@onready var 返回主菜单: Button = $暂停列表/返回主菜单
@onready var 退出游戏: Button = $暂停列表/退出游戏


func _ready() -> void:
	继续游戏.pressed.connect(继续游戏_on)
	返回主菜单.pressed.connect(返回主菜单_on)
	退出游戏.pressed.connect(退出游戏_on)

func 继续游戏_on() -> void:
	流程.继续游戏()

func 返回主菜单_on() -> void:
	流程.返回主菜单()

func 退出游戏_on() -> void:
	流程.退出游戏()
