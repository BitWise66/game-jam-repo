extends CharacterBody2D


@export var npc_name = ""
func _ready() -> void:
	$name.text = npc_name

func show_name():
	$name.visible = true
