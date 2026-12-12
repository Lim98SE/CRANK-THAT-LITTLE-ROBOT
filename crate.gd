extends CharacterBody2D

const gravity: float = 2

func _physics_process(delta: float) -> void:
	velocity.y += gravity
	velocity.x = move_toward(velocity.x, 0, 100 * delta)
	
	move_and_slide()
