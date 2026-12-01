# Script that can connect to a series of puzzles,
# and will only remove itself after all the puzzles are gone.

#POSSIBLE BUG ON LOAD - NEED TO TEST. 
extends Node

@export var connected_puzzles : Array[String]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GM.puzzle_found.connect(_found_puzzle)

	# Hopefully prevents loading bugs, but unsure.
	call_deferred("checkExistence")
	
# Checks if any puzzles in the list have been solved. Could be made more efficient.
func _found_puzzle(found_puzzle: Puzzle) -> void:
	checkExistence()


# Iterates through connected_puzzles backwards and removes any that have been solved.
func checkExistence() -> void:
	for i in range(connected_puzzles.size()-1,-1,-1):
		if (GM.deleted_dict.get(connected_puzzles[i]) != null):
			connected_puzzles.remove_at(i)
	if (connected_puzzles.size() <= 0):
		queue_free()
