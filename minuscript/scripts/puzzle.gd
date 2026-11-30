class_name Puzzle
extends Node

@export var solution: String

func _ready() -> void:
	GM.word_dict[solution.to_lower()] = self
	
func destroy():
	destroy_without_effects()
	
func destroy_without_effects():
	queue_free()
