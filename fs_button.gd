extends CheckButton

func _ready() -> void:
	set_pressed_no_signal(SaveManager.save_file["fullscreen"])

func _pressed() -> void:
	SaveManager.save_file["fullscreen"] = button_pressed
	
	if SaveManager.save_file["fullscreen"] == true:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
