extends Node2D

var init_pos: Vector2
var time: float = 0

@export var driving: bool = true

func _ready() -> void:
	init_pos = global_position

func _physics_process(delta: float) -> void:
	time += delta
	
	if driving:
		global_position = init_pos + Vector2(sin(time * 4) * 16, 0)
		%Wheel.global_rotation_degrees += 600 * delta
