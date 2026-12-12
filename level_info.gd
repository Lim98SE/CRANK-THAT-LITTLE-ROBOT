extends VBoxContainer

func _ready() -> void:
	%LevelNumber.text = "EXPERIMENT %s" % (get_tree().current_scene.level_index + 1)
	%LevelName.text = get_tree().current_scene.level_name
