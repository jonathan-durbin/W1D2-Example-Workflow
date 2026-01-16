extends Sprite2D


var timer: float = 0.0
var target_y_position: float = 0.0


func _ready() -> void:
	position = Vector2(500, 500)


func _process(delta: float) -> void:
	timer += delta

	if timer >= 3.0:
		target_y_position = randf_range(0.0, 1000.0)
		position.y = target_y_position
		timer = 0.0
