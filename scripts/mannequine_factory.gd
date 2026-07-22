extends Node2D
var box_number : StringName
@export var player = CharacterBody2D 
@export var boxes = Node
var mannequins = []
enum States{
	BUILDING,
	MOVING,
	IDLE
}
var State = States.IDLE
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Eventbus.connect("doing_task",on_task_doing)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if State == States.BUILDING:
		if boxes.get_build_proggress(int(box_number)) < boxes.build_proggress_max:
			boxes.add_proggress(int(box_number),delta)
			print(boxes.get_build_proggress(int(box_number)))
			player.freeze_controls = true 
		else:
			player.freeze_controls = false
			boxes.make_box_into_mannequin(int(box_number))
			State = States.IDLE
	if State == States.MOVING:
		for mannequin in mannequins:
			mannequin.position = player.position
		

func on_task_doing(task,specific):
	if task == "building_mannequin":
		State = States.BUILDING
		mannequins.clear()
		box_number = specific
		print(box_number)
	if task == "moving mannequin":
		State = States.MOVING
		mannequins.append(specific)
	if task == "dropping off mannequin":
		State = States.IDLE
		print(mannequins)
		for mannequin in mannequins:
			mannequin.position = Vector2(400,120)
			mannequin.on_conveyor = true
			
			await get_tree().create_timer(1).timeout
		mannequins.clear()
