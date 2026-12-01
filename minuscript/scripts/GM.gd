#Game Manager
extends Node

signal puzzle_found(puzzle: Puzzle)

var word_dict: Dictionary = {}
var deleted_dict: Dictionary = {}

# Loads the game after all 
func _ready() -> void:
	call_deferred("load_game")
	

func word_input(word: String) -> bool:
	var lower_word = word.to_lower()
	if (lower_word == "reset"):
		DirAccess.remove_absolute("user://minuscriptsavegame.save")
		get_tree().quit()
	if (word_dict.get(lower_word)):
		print("Puzzle found!")
		puzzle_found.emit(word_dict.get(lower_word))
		return true
	return false
	
# Saves the word dict to a file on the computer.
func save_game():
	if (deleted_dict.size() > 0):
		var save_file = FileAccess.open("user://minuscriptsavegame.save", FileAccess.WRITE)
		var json_string = JSON.stringify(deleted_dict, "\t")
		if save_file:
			save_file.store_string(json_string)
			save_file.close()
		else:
			push_error("Failed to save file! Uh oh!")

# Reads a file on the computer and deletes the appropriate puzzles. Done in a roundabout way.
func load_game():
	if !FileAccess.file_exists("user://minuscriptsavegame.save"):
		print("No save file found!!")
		return

	
	var save_file = FileAccess.open("user://minuscriptsavegame.save", FileAccess.READ)
	var newDict = save_file.get_as_text()
	
	var json = JSON.new()
	var parse_result = json.parse(newDict)
	if (parse_result != OK):
		print("JSON Parse Error: ", json.get_error_message(), " at line ", json.get_error_line())
	
	deleted_dict = json.data
	
	if !(deleted_dict is Dictionary):
		push_error("Save file data is not a Dictionary!")
		return
	
	if (deleted_dict == null):
		push_error("Empty save file!")
		return

	for key in deleted_dict.keys():
		var p = word_dict.get(key)
		word_dict.erase(key)
		p.destroy_without_effects()
