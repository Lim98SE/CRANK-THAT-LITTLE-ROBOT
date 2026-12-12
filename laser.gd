extends StaticBody2D

@export var channel: int = 0

var update_frame: int = 0
var tick: int = 0

func _ready() -> void:
	update_frame = randi_range(0, 15)

func _physics_process(delta: float) -> void:
	var coll_point: Vector2 = Vector2(0, 0)
	
	if WireManager.Wires[channel] == true:
		return
	
	if $RayCast2D.is_colliding():
		coll_point = to_local($RayCast2D.get_collision_point())
		
		var body: Node = $RayCast2D.get_collider()
		
		if body is Player:
			if body.alive:
				body.die()
			
			%Burning.stop()
		
		else:
			if !%Burning.playing: %Burning.play()
	
	tick += 1
	
	if tick % 16 != update_frame:
		return
	
	$LaserLine.clear_points()
	$LaserLine.add_point(Vector2(0, 0))
	
	var osc_points: int = floor(Vector2(0, 0).distance_to(coll_point) / 8)
	
	for i in range(osc_points):
		var point: Vector2 = Vector2.ZERO.lerp(coll_point, (1 / float(osc_points)) * i)
		point += Vector2(randf_range(-4, 4), 0)
		$LaserLine.add_point(point)
	
	$LaserLine.add_point(coll_point + Vector2(0, -1))
	$LaserLine.add_point(coll_point)
	
	$LaserBackline.points = $LaserLine.points.duplicate()
