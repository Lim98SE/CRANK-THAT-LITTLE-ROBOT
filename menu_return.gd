extends Node

func _cranked():
	LoadManager.start_loading("res://menu.tscn")

func _ready() -> void:
	CrankManager.CrankedTo11.connect(_cranked)
