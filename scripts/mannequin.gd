extends StaticBody2D
var on_conveyor = false

func _physics_process(delta: float) -> void:
	if on_conveyor:
		position.x += 100 * delta
	
