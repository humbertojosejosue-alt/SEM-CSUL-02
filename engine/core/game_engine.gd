extends Node
class_name GameEngine

signal game_started
signal game_paused

var is_running: bool = false
var game_time: float = 0.0

@onready var controls = $SistemaControles
@onready var camera_system = $SistemaCamera
@onready var vegetation = $SistemaVegetacao

func _ready():
	print("[SEM-CSUL 02] ✅ Motor carregado")

func _process(delta):
	if is_running:
		game_time += delta

func start_game():
	is_running = true
	game_started.emit()
	print("[SEM-CSUL 02] 🎮 Jogo iniciado")
