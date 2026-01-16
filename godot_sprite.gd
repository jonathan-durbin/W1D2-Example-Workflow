extends Sprite2D


var timer: float = 0.0


func _ready() -> void:
	position = Vector2(500, 500)


func _process(delta: float) -> void:
	timer += delta

	if timer >= 3.0:
		position.y = 500
		timer = 0.0
