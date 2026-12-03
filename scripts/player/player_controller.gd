extends CharacterBody3D

@export var speed: float = 5.0
@export var sprint_speed: float = 8.0
@export var jump_force: float = 4.0
@export var gravity: float = 9.8

var velocity: Vector3 = Vector3.ZERO

func _physics_process(delta: float) -> void:
	var dir: Vector3 = Vector3.ZERO
	
	if Input.is_action_pressed("move_forward"):
		dir -= transform.basis.z
	if Input.is_action_pressed("move_backward"):
		dir += transform.basis.z
	if Input.is_action_pressed("move_left"):
		dir -= transform.basis.x
	if Input.is_action_pressed("move_right"):
		dir += transform.basis.x
	
	dir = dir.normalized()
	
	var current_speed: float = speed
	if Input.is_action_pressed("sprint"):
		current_speed = sprint_speed
	
	if dir != Vector3.ZERO:
		look_at(global_position + dir, Vector3.UP)
		velocity.x = dir.x * current_speed
		velocity.z = dir.z * current_speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
		velocity.z = move_toward(velocity.z, 0, speed)
	
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_force
	
	velocity.y -= gravity * delta
	
	move_and_slide()
