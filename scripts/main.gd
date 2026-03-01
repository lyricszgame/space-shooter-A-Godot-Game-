extends Node

var enemies = load("res://scenes/enemy.tscn")
var window = Vector2(420, 720)
var offset = 16
var score = 0 : set = set_score

var color_h = 100.0

func _ready() -> void:
	get_tree().paused = false
	$CanvasLayer/MarginContainer2/HBoxContainer/Health.label_settings.font_color = Color.from_hsv(color_h / 360.0, 1.0, 1.0)
	
func _on_timer_timeout() -> void:
	var enemy = enemies.instantiate()
	enemy.scale = Vector2(0.5, 0.5)
	enemy.global_position = Vector2(randi_range(0 + offset, window.x - offset), -36)
	$Enemies.add_child(enemy)
	$Timers/Timer.wait_time = randf_range(0.6, 1.4)
	$Timers/Timer.start()


func player_hurt(e):
	color_h = float(e)
	$CanvasLayer/MarginContainer2/HBoxContainer/Health.label_settings.font_color = Color.from_hsv(color_h / 360.0, 1.0, 1.0)
	set_health(e)

func set_health(e):
	$CanvasLayer/MarginContainer2/HBoxContainer/Health.text = "Health: " + str(e)
	
func set_score(e):
	score = e
	$CanvasLayer/MarginContainer2/HBoxContainer/Score.text = "Score: " + str(e)

func game_over():
	get_tree().paused = true
	$CanvasLayer/MarginContainer.show()

func _on_button_pressed() -> void:
	get_tree().reload_current_scene()
