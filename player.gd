extends CharacterBody2D

@export var speed = 400
@export var jump_force = -600
@export var gravity = 1200
var screen_size
var current_animation = ""

func _ready() -> void:
	screen_size = get_viewport_rect().size
	position = Vector2(screen_size.x / 2, screen_size.y - 100)
	add_to_group("player")

func _physics_process(delta: float) -> void:
	var direction = Vector2.ZERO
	var is_running = false

	# Apply gravity
	velocity.y += gravity * delta

	# Jump
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = jump_force

	if Input.is_action_pressed("move_right"):
		direction.x += 1
	if Input.is_action_pressed("move_left"):
		direction.x -= 1
	if Input.is_action_pressed("run_right"):
		direction.x += 1
		is_running = true
	if Input.is_action_pressed("run_left"):
		direction.x -= 1
		is_running = true

	if direction.length() > 0:
		velocity.x = direction.normalized().x * (speed * (2.0 if is_running else 1.0))

		if is_running and not $RunSound.playing:
			$RunSound.play()
		elif not is_running:
			$RunSound.stop()

		var new_animation = ""
		if velocity.x > 0:
			new_animation = "run_right" if is_running else "right"
		elif velocity.x < 0:
			new_animation = "run_left" if is_running else "left"

		if new_animation != current_animation and new_animation != "":
			current_animation = new_animation
			$AnimatedSprite2D.animation = new_animation
			$AnimatedSprite2D.frame = 0
			$AnimatedSprite2D.play()
	else:
		velocity.x = 0
		$RunSound.stop()
		$AnimatedSprite2D.stop()
		current_animation = ""

	move_and_slide()
	position.x = clamp(position.x, 0, screen_size.x)
