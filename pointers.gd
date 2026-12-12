extends Node2D

var width: float = 0

func _physics_process(delta: float) -> void:
	$ArrowLeft.position.x = lerpf($ArrowLeft.position.x, -(width + 32) / 2, 0.05)
	$ArrowRight.position.x = lerpf($ArrowRight.position.x, (width + 32) / 2, 0.05)
