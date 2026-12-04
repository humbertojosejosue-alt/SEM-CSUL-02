extends Node3D

@export var dialogue_text: String = "Olá, viajante..."
@export var interaction_distance: float = 2.8

var player_near: bool = false

func _process(delta: float):
	var player = get_node_or_null("/root/Main/Player")
	if player:
		var dist = global_position.distance_to(player.global_position)
		player_near = dist < interaction_distance

func can_interact() -> bool:
	return player_near
