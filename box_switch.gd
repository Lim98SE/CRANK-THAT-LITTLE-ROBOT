extends Area2D

@export var channel: int = 0

func _body_enter(body: Node2D):
	if body.is_in_group("Crate"):
		body.velocity = Vector2.ZERO
		body.global_rotation_degrees = 0
		body.set_deferred("global_position", global_position)
		WireManager.enable(channel)

func _body_exit(body: Node2D):
	if body.is_in_group("Crate"):
		WireManager.disable(channel)

func _ready() -> void:
	body_entered.connect(_body_enter)
	body_exited.connect(_body_exit)
