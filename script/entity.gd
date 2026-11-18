class_name Entity
extends Node

@export var dialogue: DialogueResource

func _on_interactable_area_interacted() -> void:
	DialogueManager.show_dialogue_balloon(dialogue, "start")
