extends Label

@export var crank_range: float = 3

@export var step_thresh: float = 0.5
@export var target_value: float = 1.0

func _ready() -> void:
	var progress: float = float(CrankManager.crank_value) / crank_range
	var fade: bool = false
	
	if step_thresh > target_value:
		fade = progress < step_thresh
	
	else:
		fade = progress > step_thresh
	
	if fade: modulate.a = 1
	else: modulate.a = 0

func _physics_process(delta: float) -> void:
	var progress: float = float(CrankManager.crank_value) / 3
	var fade: bool = false
	
	if step_thresh > target_value:
		fade = progress < step_thresh
	
	else:
		fade = progress > step_thresh
	
	if fade: modulate.a = lerpf(modulate.a, 1.0, 0.1)
	else: modulate.a = lerpf(modulate.a, 0.0, 0.1)
		
