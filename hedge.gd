extends StaticBody2D
var screen_size


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	screen_size = get_viewport_rect().size
	position = Vector2(screen_size.x / 2 - 900, screen_size.y - 150)
	$Sprite2D.scale = Vector2(0.3, 0.3) # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
