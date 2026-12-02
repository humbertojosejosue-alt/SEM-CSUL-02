extends StaticBody3D
class_name ArvoreSolida

@export var tree_name: String = "Árvore"
@export var wind_sway: bool = true
@export var sway_strength: float = 0.8

var time: float = 0.0

func _ready():
	if not get_node_or_null("Collision"):
		var col = CollisionShape3D.new()
		col.name = "Collision"
		var shape = CylinderShape3D.new()
		shape.radius = 0.45
		shape.height = 2.8
		col.shape = shape
		col.position = Vector3(0, 1.4, 0)
		add_child(col)
		print("[Árvore] ✅ ", tree_name, " — Colisão ativa")

func _process(delta):
	if wind_sway:
		time += delta * 0.25
		var sway = sin(time) * sway_strength
		rotation.z = deg_to_rad(sway)
		rotation.x = deg_to_rad(sway * 0.4)
