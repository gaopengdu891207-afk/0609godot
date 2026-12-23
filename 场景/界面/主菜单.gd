extends Control

@onready var 选择地图: OptionButton = $按钮列表/选择地图
@onready var 开始游戏: Button = $按钮列表/开始游戏
@onready var 退出游戏: Button = $按钮列表/退出游戏


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	选择地图.add_item("地图1")
	选择地图.add_item("地图2")
	选择地图.get_popup().add_theme_font_size_override("font_size", 32)
	
	选择地图.item_selected.connect(选择地图_on)
	开始游戏.pressed.connect(开始游戏_on)
	退出游戏.pressed.connect(退出游戏_on)

func 选择地图_on() -> void:
	流程.所选地图 = 选择地图.get_item_text(选择地图.selected)

func 开始游戏_on() -> void:
	流程.开始游戏()

func 退出游戏_on() -> void:
	流程.退出游戏()
  
