extends Node3D

@export var sway_speed: float = 1.5
@export var sway_amount: float = 0.05
@export var player_detection_range: float = 3.0

var time: float = 0.0
var player: Node3D = null

func _ready() -> void:
	player = get_node_or_null("/root/MainScene/Player")

func _process(delta: float) -> void:
	time += delta * sway_speed
	var factor: float = 1.0
	
	if player and global_position.distance_to(player.global_position) < player_detection_range:
		factor = 2.0
	
	rotation.z = sin(time) * sway_amount * factor
	rotation.x = cos(time * 1.3) * sway_amount * factor * 0.5
