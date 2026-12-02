extends Node
class_name SistemaVegetacao

@export var activation_radius: float = 2.2
var plants: Array = []

func register_plant(plant):
	if not plant in plants:
		plants.append(plant)

func update_player_position(player_pos: Vector3):
	for p in plants:
		if is_instance_valid(p):
			var dist = player_pos.distance_to(p.global_position)
			p.set_proximity(dist)
