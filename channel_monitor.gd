extends ColorRect

var channel: int = 0

func _process(delta: float) -> void:
	if WireManager.Wires[channel] == false: color = Color.BLACK
	else: color = Color.LIME
