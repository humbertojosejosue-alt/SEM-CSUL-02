extends Node

var interactables: Array = []
var active_dialogue: String = ""
var show_dialogue: bool = false

func _ready():
	interactables = get_tree().get_nodes_in_group("interactable")

func _process(delta):
	show_dialogue = false
	for obj in interactables:
		if obj.can_interact():
			if obj.has_method("dialogue_text"):
				active_dialogue = obj.dialogue_text
			else:
				active_dialogue = obj.interaction_message
			show_dialogue = true
			break
