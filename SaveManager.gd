extends Node

var default_save_file: Dictionary = {
	"chips": [
		[false, false, false],
		[false, false, false],
		[false, false, false],
	],
	
	"beaten_levels": [false, false, false],
	"visited_levels": [false, false, false],
	
	"volume_sfx": 0,
	"volume_music": 0,
	"fullscreen": true,
	
	"records": [
		100000000,
		100000000,
		100000000
	]
}

var first_time: bool = false

var save_file: Dictionary = default_save_file.duplicate()

const SAVE_PATH: String = "user://save.json"

func load_save():
	var handler: FileAccess
	
	if !FileAccess.file_exists(SAVE_PATH):
		handler = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
		handler.store_string(JSON.stringify(default_save_file))
		handler.close()
		save_file = default_save_file.duplicate()
		
		first_time = true
		return
	
	first_time = false
		
	handler = FileAccess.open(SAVE_PATH, FileAccess.READ)
	
	save_file = JSON.parse_string(handler.get_as_text())
	
	AudioServer.set_bus_volume_linear(2, float(save_file["volume_sfx"]) / 100)
	AudioServer.set_bus_volume_linear(1, float(save_file["volume_music"]) / 100)
	
	if save_file["fullscreen"] == true:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)

func save():
	var handler: FileAccess
	handler = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	handler.store_string(JSON.stringify(save_file))
