extends StaticBody2D
var screen_size

func _ready() -> void:
	screen_size = get_viewport_rect().size
	position = Vector2(screen_size.x / 2 - 1000, screen_size.y - 150)
	$Sprite2D.scale = Vector2(0.3, 0.3) 


func _process(delta: float) -> void:
	pass
