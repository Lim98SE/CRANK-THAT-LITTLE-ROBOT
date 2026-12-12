extends Sprite2D

var target_angle: float = 0
var target_height: float = 0

func _physics_process(delta: float) -> void:
	target_angle = lerp_angle(deg_to_rad(0), deg_to_rad(90), CrankManager.crank_float)
	
	global_rotation = lerp_angle(global_rotation, target_angle, 0.05)
	
	if abs(global_rotation_degrees) >= 85:
		if $CenterChecker.is_colliding():
			if $CenterChecker.get_collider() is TileMapLayer:
				var tmap: TileMapLayer = $CenterChecker.get_collider()
				target_height = ($CenterChecker.get_collision_point().distance_to($Waterfall.position))
				
				for i in range(8):
					var coords: Vector2i = tmap.local_to_map(tmap.to_local(to_global($CenterChecker.get_collision_point())))
					tmap.set_cell(coords, 0, Vector2i(1, 4))
	
	$Waterfall.region_rect.size.x = lerpf($Waterfall.region_rect.size.x, target_height, 0.05)
