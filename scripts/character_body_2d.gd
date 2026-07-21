extends CharacterBody2D


const SPEED = 150.0
const JUMP_VELOCITY = -400.0
var current_task = ""
func _ready() -> void:
	position.x = SceneManager.player_position.x
	position.y = SceneManager.player_position.y
func _physics_process(delta: float) -> void:
	
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction_x := Input.get_axis("move_left", "move_right")
	var direction_y := Input.get_axis("move_up","move_down")
	if direction_x:
		velocity.x = direction_x * SPEED
		if direction_x == 1:
			$AnimatedSprite2D.flip_h = false
		else:
			$AnimatedSprite2D.flip_h = true
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		
	if direction_y:
		velocity.y = direction_y*SPEED
	else:
		velocity.y = move_toward(velocity.y, 0, SPEED)

	move_and_slide()

func _process(delta: float) -> void:
	print(current_task)
	if Input.is_action_just_pressed("Do_action") and current_task:
		if current_task.is_in_group("Boxes"):
			print("signal emitted")
			Eventbus.emit_signal("doing_task","building_mannequin",current_task.name)
			
		#if current_task.name=="bed":
			#print("sleep")
			#Eventbus.emit_signal("doing_task","sleeping",current_task.name)
	for i in range(get_slide_collision_count()):
		var collision = get_slide_collision(i)
		var room_name = collision.get_collider().name
		Eventbus.emit_signal("entered_door",room_name, position)
		
								
	

func _on_interaction_area_area_entered(area: Area2D) -> void:
	current_task = area
	print("current_taskset")

func _on_interaction_area_area_exited(area: Area2D) -> void:
	current_task = ""
