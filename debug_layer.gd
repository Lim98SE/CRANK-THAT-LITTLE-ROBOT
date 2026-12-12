extends GridContainer

const monitor_scene: PackedScene = preload("res://channel_monitor.tscn")

func _ready() -> void:
	for i in range(len(WireManager.Wires)):
		var monitor: ColorRect = monitor_scene.instantiate()
		monitor.channel = i
		add_child(monitor)
