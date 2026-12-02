extends Node
class_name SistemaControles

var forward: bool = false
var backward: bool = false
var left: bool = false
var right: bool = false
var jump: bool = false
var sprint: bool = false

func _process(delta):
	forward = Input.is_action_pressed("move_forward")
	backward = Input.is_action_pressed("move_backward")
	left = Input.is_action_pressed("move_left")
	right = Input.is_action_pressed("move_right")
	jump = Input.is_action_just_pressed("jump")
	sprint = Input.is_action_pressed("sprint")

func get_movement_direction() -> Vector3:
	var x = (1.0 if right else 0.0) - (1.0 if left else 0.0)
	var z = (1.0 if backward else 0.0) - (1.0 if forward else 0.0)
	var dir = Vector3(x, 0.0, z)
	return dir.normalized() if dir.length() > 0 else Vector3.ZERO
