extends Area2D

func _body_enter(body: Node2D):
	if $Sprite2D.frame == 1: return
	
	if body is Player:
		$Sprite2D.frame = 1
		$AudioStreamPlayer2D.play()
		body.spawn = global_position

func _ready() -> void:
	body_entered.connect(_body_enter)
