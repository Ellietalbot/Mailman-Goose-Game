extends Node

@export var mail_scene: PackedScene
var score = 0
var spawn_timer = 0
var spawn_interval = 1.0
  # seconds between mail spawns

func _ready() -> void:
	$Music.play()
	

func add_score(points: int) -> void:
	score += points
	$ScoreLabel.text = "Score: " + str(score)
	
func _process(delta: float) -> void:
	
	spawn_timer += delta
	if spawn_timer >= spawn_interval:
		spawn_timer = 0
		spawn_mail()

func spawn_mail() -> void:
	var mail = mail_scene.instantiate()
	add_child(mail)
