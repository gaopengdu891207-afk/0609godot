extends Node

signal 游戏开始

var 所选地图: String = "地图1"
var 暂停: bool = false

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("暂停"):
		if 暂停:
			继续游戏()
			暂停 = false
		else: 
			暂停游戏()

func 主菜单页面() -> void:
	文件.挂载("主菜单", UI.get_node("系统层"))
	
func 开始游戏() -> void:
	游戏开始.emit()

func 暂停游戏() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	get_tree().paused = true
	文件.挂载("暂停菜单", UI.get_node("系统层"))
	暂停 = true

func 继续游戏() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	get_tree().paused = false
	文件.卸载("暂停菜单")
	暂停 = false

func 返回主菜单() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	get_tree().paused = false
	文件.卸载所有()
	文件.挂载("主菜单", UI.get_node("系统层"))
	暂停 = false

func 退出游戏() -> void:
	get_tree().quit()
