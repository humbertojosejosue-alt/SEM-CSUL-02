extends CharacterBody3D

@export var walk_speed: float = 4.5
@export var run_speed: float = 7.5
@export var jump_force: float = 5.0
@export var gravity: float = 9.8
@export var rot_smooth: float = 8.0

@onready var controls = $"/root/SistemaControles"
@onready var camera_system = $"/root/SistemaCamera"
@onready var vegetation = $"/root/SistemaVegetacao"

var current_speed: float = 0.0

func _ready():
	camera_system.set_target(self)
	print("[Personagem] ✅ Pronto")

func _physics_process(delta):
	if not is_on_floor():
		velocity.y -= gravity * delta
	
	var input_dir = controls.get_movement_direction()
	var moving = input_dir != Vector3.ZERO
	current_speed = run_speed if (controls.sprint and moving) else walk_speed
	
	if moving:
		var desired_rot = atan2(input_dir.x, input_dir.z)
		rotation.y = lerp(rotation.y, desired_rot, rot_smooth * delta)
		var forward = Vector3(sin(rotation.y), 0, cos(rotation.y))
		velocity.x = forward.x * current_speed
		velocity.z = forward.z * current_speed
	else:
		velocity.x = move_toward(velocity.x, 0, 15.0)
		velocity.z = move_toward(velocity.z, 0, 15.0)
	
	if controls.jump and is_on_floor():
		velocity.y = jump_force
	
	move_and_slide()
	vegetation.update_player_position(global_position)
