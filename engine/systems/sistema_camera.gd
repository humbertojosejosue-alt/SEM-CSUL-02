extends Node3D
class_name SistemaCamera

@export var target: Node3D
@export var distance: float = 7.0
@export var height: float = 2.5
@export var smoothness: float = 0.08
@export var look_offset: float = 1.8

func set_target(new_target: Node3D):
	target = new_target

func _process(delta):
	if not target: return
	var desired = target.global_position + Vector3(0, height, 0)
	var back_dir = -transform.basis.z
	var target_pos = desired + back_dir * distance
	global_position = global_position.lerp(target_pos, smoothness)
	look_at(target.global_position + Vector3(0, look_offset, 0), Vector3.UP)
