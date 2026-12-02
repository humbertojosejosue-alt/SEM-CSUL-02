extends Node3D
class_name PlantaInterativa

@export var sway_amount: float = 5.0
@export var sway_speed: float = 2.5
@export var sensitivity: float = 1.0
@export var wind_enabled: bool = true

var proximity: float = 999.0
var target_tilt: float = 0.0
var current_tilt: float = 0.0
var time: float = 0.0

func _ready():
	$"/root/SistemaVegetacao".register_plant(self)

func set_proximity(distance: float):
	proximity = distance

func _process(delta):
	time += delta
	var wind = sin(time * 1.1) * 0.7 + cos(time * 0.65) * 0.3 if wind_enabled else 0.0
	var reaction = 0.0
	if proximity < 2.5:
		var f = 1.0 - (proximity / 2.5)
		reaction = pow(f, 1.4) * sway_amount * sensitivity
	target_tilt = wind + reaction
	current_tilt = lerp(current_tilt, target_tilt, delta * sway_speed)
	rotation.z = deg_to_rad(current_tilt * 0.28)
	rotation.x = deg_to_rad(current_tilt * 0.12)
