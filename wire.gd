extends Node2D

@export var channel: int = 0

func _physics_process(_delta: float) -> void:
	modulate.a = 1.0 if WireManager.Wires[channel] else 0.25
