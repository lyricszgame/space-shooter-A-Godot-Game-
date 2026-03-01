extends Area2D

var dir = Vector2(0, -1)
var SPEED = 350

func _process(delta: float) -> void:
	position += dir * SPEED * delta
	
	if (position.y < -64):
		queue_free()

func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("enemies"):
		area.queue_free()
		get_tree().get_first_node_in_group("main").score += 50
		queue_free()
