extends Area2D

var dir = Vector2(0, 1)
var SPEED = 300

func _process(delta: float) -> void:
	position += dir * SPEED * delta
	
	if (position.y > 720 + 64):
		queue_free()


func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("player"):
		area.health -= 10
		queue_free()
