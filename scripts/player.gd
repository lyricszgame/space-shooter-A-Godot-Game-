extends Area2D

var dir = 0
var SPEED = 350

var health = 100 : set = set_health

var offset = Vector2(0, -32)
var offset_boundX = 32
var window = Vector2(420, 720)

var player_bullets = load("res://scenes/player_bullet.tscn")

func _process(delta: float) -> void:
	dir = Input.get_axis("left", "right")
	position.x += dir * delta * SPEED 
	
	position.x = clamp(position.x, 0 + offset_boundX, window.x - offset_boundX)
	
	if Input.is_action_just_pressed("shoot"): 
		var player_bullet = player_bullets.instantiate()
		player_bullet.global_position = global_position + offset
		get_tree().get_first_node_in_group("PBullets").add_child(player_bullet)

func set_health(e):
	health = e
	if (health < 0):
		get_tree().get_first_node_in_group("main").game_over()
	get_tree().get_first_node_in_group("main").player_hurt(health)
