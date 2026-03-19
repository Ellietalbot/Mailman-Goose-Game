extends Area2D
@export var fall_speed = 200
var screen_size
var mail_type = ""
const MAIL_TYPES = ["letter1", "letter2", "newspaper1", "newspaper2", "package1", "package2", "postcard"]

func _ready() -> void:
	screen_size = get_viewport_rect().size
	position.x = randf_range(0, screen_size.x)
	position.y = 0
	$AnimatedSprite2D.scale = Vector2(0.5, 0.5)
	mail_type = MAIL_TYPES[randi() % MAIL_TYPES.size()]
	$AnimatedSprite2D.animation = mail_type
	$AnimatedSprite2D.play()
	if mail_type.begins_with("package"):
		fall_speed = 400
	body_entered.connect(_on_body_entered)

func _on_body_entered(body) -> void:
	if body.is_in_group("player"):
		if mail_type.begins_with("package"):
			get_parent().add_score(3)
		elif mail_type.begins_with("newspaper"):
			get_parent().add_score(2)
		else:
			get_parent().add_score(1)
		queue_free()

func _process(delta: float) -> void:
	position.y += fall_speed * delta
	if position.y > screen_size.y:
		get_parent().mail_missed()
		queue_free()
