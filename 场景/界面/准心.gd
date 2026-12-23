extends Control


const 中心 := Vector2(64.0, 64.0)
@export var 线长 := 20.0
@export var 线宽 := 2.0

var 倍率: float = 1.0
var 当前间距 := 3.0
var 目标间距 := 3.0

@onready var 线: Array[ColorRect] = [$"上", $"下",$"左", $"右"]


func 设置间距(值: float) -> void:
	目标间距 = 值


func _process(delta: float) -> void:
	当前间距 = lerpf(当前间距, 目标间距, 1.0 - exp(-18.0 * delta))

	var 半线宽 := 线宽 * 0.5
	线[0].position = Vector2(中心.x - 半线宽, 中心.y - 当前间距 - 线长)
	线[0].size = Vector2(线宽, 线长)

	线[1].position = Vector2(中心.x - 半线宽, 中心.y + 当前间距)
	线[1].size = Vector2(线宽, 线长)

	线[2].position = Vector2(中心.x - 当前间距 - 线长, 中心.y - 半线宽)
	线[2].size = Vector2(线长, 线宽)

	线[3].position = Vector2(中心.x + 当前间距, 中心.y - 半线宽)
	线[3].size = Vector2(线长, 线宽)
