extends Node2D

func _ready() -> void:
	for i in get_children():
		if i is AnimationPlayer: continue
		i.modulate = Color("#00000080")
	
	LevelManager.GotChip.connect(got_chip)

func got_chip(index: int):
	get_child(index).modulate = Color("#FFFFFF")
	$Animations.play("GotChip")
