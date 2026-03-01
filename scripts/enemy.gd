extends Area2D

var SPEED = randi_range(200, 300)
var dir = Vector2(0, 1)

var offset = Vector2(0, 32)

var shoot_time = randf_range(0.8, 1.2)

var enemy_bullets = load("res://scenes/enemy_bullet.tscn") 

var COLORS = [
	Color.PERU, 
	Color.AQUA,
	Color.WEB_GREEN, 
	Color.YELLOW
]

func _ready() -> void:
	$Timer.wait_time = shoot_time
	$Timer.start()
	$Sprite2D.modulate = COLORS.pick_random()
	
func _process(delta) -> void:
	position += dir * SPEED * delta
	
	if (position.y > 720 + 64):
		get_tree().get_first_node_in_group("player").health -= 5
		queue_free()

func _on_timer_timeout() -> void:
	var enemy_bullet = enemy_bullets.instantiate()
	enemy_bullet.global_position = global_position + offset
	get_tree().get_first_node_in_group("EBullets").add_child(enemy_bullet)
