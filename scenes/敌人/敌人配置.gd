extends Resource

@export var 敌人场景: PackedScene
@export_range(1, 10000, 1) var 最大血量: int = 100
@export_range(0, 50, 0.1) var 移动速度: float = 1.0
