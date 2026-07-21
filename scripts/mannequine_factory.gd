extends Node2D
var box_number : StringName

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
		pass

func on_task_doing(task,specific):
	if task == "building_mannequin":
		State = States.BUILDING
		box_number = specific
		print(box_number)
