extends Node2D

const MIN_ANGLE: float = -80

@export var angle_max: int = 9

var active: bool = true
var invert: bool = false

var angle: float = 0:
	set(value):
		if value != angle:
			$Snap.play()
			$Snap.pitch_scale = remap(angle, 0, angle_max, 1, 3)
		
		angle = value

func _ready() -> void:
	global_rotation_degrees = remap(angle, 0, angle_max, MIN_ANGLE, 0) - 10

func _physics_process(delta: float) -> void:
	$CrankHandle.global_rotation = 0
	
	$Line2D.clear_points()
	$Line2D.add_point(Vector2(0, 0))
	$Line2D.add_point($CrankHandle.position)
	
	$Line2D2.points = $Line2D.points
	
	$CrankHandle.position.y = 0
	
	if Input.is_action_pressed("click"):
		global_rotation = global_position.direction_to(get_global_mouse_position()).angle()
		
		global_rotation_degrees = clampf(global_rotation_degrees, MIN_ANGLE, 0)
	
		angle = round(remap(global_rotation_degrees, MIN_ANGLE, 0, 0, angle_max))
		
		if (angle == angle_max):
			if get_global_mouse_position().x > to_global(Vector2(80, 0)).x:
				$CrankHandle.global_position.x = get_global_mouse_position().x
				%ValueLabel.text = "11"
				CrankManager.crank_value = angle_max
				return
			
			else:
				$CrankHandle.position.x = 64
	
	else:
		if Input.is_action_just_released("click") and $CrankHandle.position.x > 80 and angle == angle_max:
			CrankManager.CrankedTo11.emit()
			$Eleven.play()
			
		$CrankHandle.position = Vector2(64, 0)

	if Input.is_action_just_released("click"):
		var target_angle: float = remap(angle, 0, angle_max, MIN_ANGLE, 0)
		var tween: Tween = get_tree().create_tween()
		tween.set_ease(Tween.EASE_IN_OUT)
		tween.set_trans(Tween.TRANS_SPRING)
		tween.tween_property(self, "global_rotation_degrees", target_angle, 0.1)
		tween.play()
		
		$LockIn.play()
	
	%ValueLabel.text = str(int(angle + 1)).pad_zeros(2)
	$CrankValueRoot.global_rotation_degrees = 0
	
	var target_pos: float = remap(angle, 0, angle_max, 1, 62)
	%Needle.position.x = lerpf(%Needle.position.x, target_pos, 0.1)
	
	CrankManager.crank_value = angle
