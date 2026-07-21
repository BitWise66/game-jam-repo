extends Node

var mannequine_factory := preload("res://scenes/mannequine_factory.tscn")
var house = preload("res://scenes/house.tscn")
var player = preload("res://scenes/character_body_2d.tscn")
var main = preload("res://scenes/main.tscn")
var player_position = Vector2(587,308)
var player_main_position = Vector2()

func _ready() -> void:
	Eventbus.connect("entered_door",on_door_entered)


func on_door_entered(room,main_position):
	match room:
		"mannequine_factory_door":
			get_tree().change_scene_to_packed(mannequine_factory)
			player_position = Vector2(15,358)
			player_position.x += 10
			player_main_position = main_position
			player_main_position.x += 25
		"house_door":
				get_tree().change_scene_to_packed(house)
				player_position=Vector2(1112,541)
				player_position.x -= 10
				player_main_position = main_position
				player_main_position.x += 25
			
		"main":
			get_tree().change_scene_to_packed(main)
			player_position = player_main_position
