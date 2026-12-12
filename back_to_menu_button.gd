extends Button

func _pressed() -> void:
	SaveManager.save()
	LoadManager.start_loading("res://menu.tscn")
