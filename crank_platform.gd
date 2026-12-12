@tool
extends AnimatableBody2D
class_name CrankPlatform

@export var min_pos: Vector2
@export var max_pos: Vector2

@export var shape: RectangleShape2D

@export var speed_multiplyer: int = 1

@export var has_line: bool = true

var global_min: Vector2
var global_max: Vector2

var init_frames: int = 10
var direction: Vector2

var shake_interval: int = 0
var shake_interval_total: int = 0

@export var dir_offset: Vector2

var orig_pos: Vector2

func _ready() -> void:
	$CollisionShape2D.shape = shape
	$Panel.size = shape.size
	$Panel.position = -shape.size / 2
	
	orig_pos = -shape.size / 2
	
	$Min/GhostPlat.size = shape.size
	$Min/GhostPlat.position = -shape.size / 2
	
	$Max/GhostPlat.size = shape.size
	$Max/GhostPlat.position = -shape.size / 2
	
	global_min = global_position + min_pos
	global_max = global_position + max_pos
	
	direction = min_pos.direction_to(max_pos) + dir_offset
	
	if !Engine.is_editor_hint():
		$Min.hide()
		$Max.hide()
		
		if !has_line: $Line2D.queue_free(); return
		
		$Line2D.clear_points()
		
		$Line2D.add_point(global_min)
		$Line2D.add_point(global_max)
		$Line2D.global_position = Vector2.ZERO
		$Line2D.name = name + "_line"
		get_node(name + "_line").reparent.call_deferred(get_parent())
		

func _process(delta: float) -> void:
	if Engine.is_editor_hint():
		if not shape: return
		$Min.position = min_pos
		$Max.position = max_pos
		
		global_min = global_position + min_pos
		global_max = global_position + max_pos
		
		$Line2D.clear_points()
		$Line2D.add_point(min_pos)
		$Line2D.add_point(max_pos)
		
		$Min/GhostPlat.size = shape.size
		$Min/GhostPlat.position = -shape.size / 2
		
		$Max/GhostPlat.size = shape.size
		$Max/GhostPlat.position = -shape.size / 2
		
		$Panel.size = shape.size
		$Panel.position = -shape.size / 2
		return
	
func _physics_process(delta: float) -> void:
	if Engine.is_editor_hint(): return
	init_frames -= 1
	
	if init_frames > 0: return
	
	global_position = global_position.lerp(
		global_min.lerp(global_max, CrankManager.crank_float),
		0.05
	)
	
	if shake_interval <= 0 and shake_interval_total > 0:
		$Panel.position = orig_pos + Vector2(randf_range(-4, 4), randf_range(-4, 4))
		shake_interval = 2
		shake_interval_total -= 1
	
	if shake_interval_total <= 0:
		$Panel.position = orig_pos
	
	shake_interval -= 1
