extends HSlider

@export_enum("Music", "Sound") var type: int
var bus: int

func _ready() -> void:
	SaveManager.load_save()
	
	bus = AudioServer.get_bus_index("Music" if type == 0 else "SFX")
	
	print(type, " ", bus)
	
	value_changed.connect(_value_changed)
	set_value_no_signal(SaveManager.save_file["volume_%s" % ("sfx" if type == 1 else "music")])

func _value_changed(new_value: float) -> void:
	AudioServer.set_bus_volume_linear(bus, float(new_value) / 100)
	
	if get_node_or_null("Tick") != null:
		$Tick.play()
	
	SaveManager.save_file["volume_%s" % ("sfx" if type == 1 else "music")] = int(new_value)
