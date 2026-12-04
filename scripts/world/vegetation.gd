extends Node3D

@export var sway_speed: float = 1.4
@export var sway_amount: float = 0.09
@export var activation_distance: float = 3.2

var base_rotation: Vector3
var time: float = 0.0
var player_near: bool = false

func _ready():
	base_rotation = rotation
	add_to_group("vegetation")

func set_player_distance(distance: float):
	player_near = distance < activation_distance

func _process(delta: float):
	time += delta * sway_speed
	var intensity: float = 1.0 if player_near else 0.12
	
	rotation.x = base_rotation.x + sin(time) * sway_amount * intensity
	rotation.z = base_rotation.z + cos(time * 0.75) * sway_amount * intensity * 0.65
