extends Node

@export var build_proggress_1 = 0.0
@export var build_proggress_2 = 0.0
@export var build_proggress_3 = 0.0
@export var build_proggress_4 = 0.0

@export var build_proggress_max = 3.0

func get_build_proggress(num):
	match num:
		1:
			return build_proggress_1
		2:
			return build_proggress_2
		3: 
			return build_proggress_3
		4: 
			return build_proggress_4
func add_proggress(num,amt):
	match num:
		1:
			build_proggress_1 += amt
		2:
			build_proggress_2 += amt
		3: 
			build_proggress_3 += amt
		4: 
			build_proggress_4 += amt

func make_box_into_mannequin(num):
	match num:
		1:
			$"box 1".visible = false
			$"box 1/box 1/CollisionShape2D".disabled = true
			$"box 1/CollisionShape2D".disabled = true
			$"../mannequins/mannequin 1".visible = true
			$"../mannequins/mannequin 1/mannequin 1".visible = true
		2:
			$"box 2".visible = false
			$"box 2/box 2/CollisionShape2D".disabled = true
			$"box 2/CollisionShape2D".disabled = true
			$"../mannequins/mannequin2".visible = true
			$"../mannequins/mannequin2/mannequin 2".visible = true
		3: 
			$"box 3".visible = false
			$"box 3/box 3/CollisionShape2D".disabled = true
			$"box 3/CollisionShape2D".disabled = true
			$"../mannequins/mannequin3".visible = true
			$"../mannequins/mannequin3/mannequin 3".visible = true
		4: 
			$"box 4".visible = false
			$"box 4/box 4/CollisionShape2D".disabled = true
			$"box 4/CollisionShape2D".disabled = true
			$"../mannequins/mannequin4".visible = true
			$"../mannequins/mannequin4/mannequin 4".visible = true
