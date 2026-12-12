extends Area2D

@export var channel: int = 0

var interactable: bool = false

func _physics_process(delta: float) -> void:
	interactable = false
	
	for body in get_overlapping_bodies():
		if body is Player:
			interactable = true
	
	if interactable: $KeyPrompt.show()
	else: $KeyPrompt.hide()
	
	if interactable and Input.is_action_just_pressed("interact"):
		WireManager.quick_toggle(channel)
