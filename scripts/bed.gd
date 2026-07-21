extends Area2D

var sleep = false

func _ready() -> void:
	Eventbus.connect("doing_task",go_to_sleep)
func go_to_sleep(task,specific):
	if task=="sleeping":
		print("slep")
