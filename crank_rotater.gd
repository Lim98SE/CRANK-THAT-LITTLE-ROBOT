extends Node2D

@export var min_angle: float
@export var max_angle: float

@export_range(0, 2560, 8) var radius: float
@export_range(0, 360, 45) var offset: float

var target_angle: float

func _ready() -> void:
	var index: int = 0
	
	for i in get_children():
		if i is Sprite2D: continue
		var angle: float = (((2 * PI) / get_child_count()) * index) + deg_to_rad(offset)
		i.set_deferred("position", Vector2.from_angle(angle) * radius)
		index += 1

var frames_till_init: int = 10

func _physics_process(delta: float) -> void:
	if frames_till_init > 0:
		var index: int = 0
	
		for i in get_children():
			var angle: float = (((2 * PI) / get_child_count()) * index) + deg_to_rad(offset)
			i.set_deferred("position", Vector2.from_angle(angle) * radius)
			index += 1
		
		frames_till_init -= 1
		
		return
		
	target_angle = lerp_angle(deg_to_rad(min_angle), deg_to_rad(max_angle), CrankManager.crank_float)
	
	global_rotation = lerp_angle(global_rotation, target_angle, 0.05)
	
	for i in get_children():
		i.global_rotation_degrees = 0

func _draw() -> void:
	draw_circle(Vector2(0, 0), radius, Color("#1a1932"), false, 4, false)
