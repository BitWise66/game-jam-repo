extends Node

func _ready() -> void:
	Eventbus.connect("doing_task",on_task)

func on_task(task,npc):
	if task == "talking":
		npc.show_name()
