extends Node

@export var mail_scene: PackedScene
var score = 0
var spawn_timer = 0
var spawn_interval = 1.5
var lives = 5

func _ready() -> void:
	$Music.play()
	

func add_score(points: int) -> void:
	score += points
	$ScoreLabel.text = "Score: " + str(score)
	mail_caught()
	
func _process(delta: float) -> void:
	
	spawn_timer += delta
	if spawn_timer >= spawn_interval:
		spawn_timer = 0
		spawn_mail()

func spawn_mail() -> void:
	var mail = mail_scene.instantiate()
	add_child(mail)

func mail_missed() -> void:
	lives -= 1
	$LivesLabel.text = "Lives: " + str(lives)
	if lives <= 0:
		game_over()
		
func mail_caught() -> void:
	if score >= 100:
		game_won()

func game_won() -> void:
	get_tree().paused = true
	$GameWonScreen.visible = true
	
func game_over() -> void:
	get_tree().paused = true
	$GameOverScreen.visible = true
	$GameOverScreen/TryAgainButton.visible = true
	
func _on_try_again_button_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()
