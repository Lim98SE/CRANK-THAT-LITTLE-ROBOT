extends Area2D

@export_enum("First", "Second", "Third") var chip_id: int = 0

var active: bool = true

func _body_enter(body: Node2D):
	if !active: return
	
	if body is Player:
		active = false
		LevelManager.got_chip(chip_id)
		
		$Chip.modulate = Color("#FFFFFF80")
		$GPUParticles2D.emitting = true
		
		$AudioStreamPlayer2D.play()

func _ready() -> void:
	body_entered.connect(_body_enter)
