extends Sprite2D


var timer: float = 0.0
var target_y_position: float = 0.0
var is_first_position: bool = false


func _ready() -> void:
	position = Vector2(500, 500)


func _process(delta: float) -> void:
	timer += delta

	if timer >= 3.0:
		if is_first_position:
			target_y_position = randf_range(0.0, 1000.0)
			is_first_position = false
		else:
			target_y_position = 0.0
			is_first_position = true
		# Final step is to set position and reset the timer
		position.y = target_y_position
		timer = 0.0
