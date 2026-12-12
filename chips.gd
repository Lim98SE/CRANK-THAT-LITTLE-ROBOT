extends Node2D

func _ready() -> void:
	var i: int = 0
	
	for _child in get_children():
		get_node("Chip" + str(i + 1)).modulate = Color("#00000080") if LevelManager.Chips[i] == false else Color("#FFFFFF")
		i += 1
