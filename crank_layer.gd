extends CanvasLayer

@export var angle_max: int = 9
@export var invert: bool = false

func _ready() -> void:
	$CrankRoot.angle_max = angle_max
	$CrankRoot.invert = true
