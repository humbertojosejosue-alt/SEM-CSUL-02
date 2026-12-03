extends StaticBody3D

@export var sway_amount: float = 0.02
@export var sway_speed: float = 1.0
var time: float = 0.0

func _process(delta: float) -> void:
	time += delta * sway_speed
	var sway = sin(time) * sway_amount
	rotation.z = sway
	rotation.x = cos(time * 0.7) * sway_amount * 0.5
