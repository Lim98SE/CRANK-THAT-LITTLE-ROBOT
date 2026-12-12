extends Node

signal CrankedTo11

var crank_value: int = 0:
	set(value):
		if value == crank_value: return
		crank_value = value
		
		if (value) == 11:
			CrankedTo11.emit()
var crank_float: float:
	get():
		return remap(float(crank_value), 0, 9, 0, 1)

var cranking: bool = false:
	set(value):
		if value != cranking:
			if value: StartCranking.emit()
			else: StopCranking.emit()
		
		cranking = value

signal StartCranking
signal StopCranking
