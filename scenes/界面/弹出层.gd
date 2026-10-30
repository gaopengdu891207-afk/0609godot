extends CanvasLayer

@onready var 失败or成功: Label = $失败or成功

func 显示游戏结果(结果: String) -> void:
	失败or成功.text = 结果
	失败or成功.show()
