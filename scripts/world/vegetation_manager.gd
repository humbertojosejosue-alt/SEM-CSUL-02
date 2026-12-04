extends Node

var vegetation_list: Array = []

func _ready():
	vegetation_list = get_tree().get_nodes_in_group("vegetation")

func _process(delta):
	var player = get_node_or_null("/root/Main/Player")
	if player:
		for veg in vegetation_list:
			var dist = veg.global_position.distance_to(player.global_position)
			veg.set_player_distance(dist)
