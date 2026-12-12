extends Node

signal WireChanged(channel: int, value: bool)

func emit_wc(channel: int):
	WireChanged.emit(channel, Wires[channel])

func enable(channel: int):
	Wires[channel] = true
	emit_wc(channel)

func disable(channel: int):
	Wires[channel] = false
	emit_wc(channel)

func quick_toggle(channel: int):
	Wires[channel] = true
	emit_wc(channel)
	
	var timer: SceneTreeTimer = get_tree().create_timer(0.1)
	timer.timeout.connect(func():
		Wires[channel] = false; emit_wc(channel))

var Wires: Array[bool]

func _ready() -> void:
	for i in range(64): Wires.append(false)
