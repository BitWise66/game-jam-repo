extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Eventbus.connect("time_tick",set_time)

func set_time(day: int , hour : int, minute : int):
	$"Hour +minutes".text = str(hour) + " : " + str(minute)
	$Day.text = "day : " + str(day)
