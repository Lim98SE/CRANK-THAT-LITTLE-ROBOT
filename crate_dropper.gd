extends Sprite2D

const crate_scene: PackedScene = preload("res://crate.tscn")
var current_crate: Node2D

@export var channel: int = 0

func drop():
	if current_crate != null:
		current_crate.queue_free()
	
	current_crate = crate_scene.instantiate()
	current_crate.global_position = global_position
	add_sibling(current_crate)

func _ready() -> void:
	WireManager.WireChanged.connect(func(target_channel: int, value: bool): if target_channel == channel and value == true: drop())
