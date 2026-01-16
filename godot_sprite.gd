extends Sprite2D


var timer: float = 0.0
var target_y_position: float = 0.0
var y_position_index: int = 0
var y_positions: Array[float] = [0.0, 50.0, 100.0, 150.0, 200.0, 500.0]
var y_position_speed: float = 5.0


func _ready() -> void:
	position = Vector2(500, 500)


func _process(delta: float) -> void:
	timer += delta

	if timer >= 3.0:
		y_position_index = (y_position_index + 1) % y_positions.size()
		target_y_position = y_positions[y_position_index]
		# Final step is to reset the timer
		timer = 0.0

	position.y = lerpf(position.y, target_y_position, delta * y_position_speed)
