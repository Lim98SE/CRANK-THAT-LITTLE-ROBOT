@tool
extends AnimatableBody2D

@export var shape: RectangleShape2D
@export var speed_multiplyer: int = 1

@export var dir_offset: Vector2

var orig_pos: Vector2
var direction: Vector2

func _ready() -> void:
	$CollisionShape2D.shape = shape
	$Panel.size = shape.size
	$Panel.position = -shape.size / 2
	
	orig_pos = -shape.size / 2

func _physics_process(delta: float) -> void:
	if !Engine.is_editor_hint():
		direction = (global_position.direction_to(get_parent().global_position) * -1) + dir_offset
		return
	if !shape: return
	$CollisionShape2D.shape = shape
	$Panel.size = shape.size
	$Panel.position = -shape.size / 2
