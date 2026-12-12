extends CharacterBody2D
class_name Player

const MAX_SPEED: float = 300
const JUMP_HEIGHT: float = 600

var coyote_frames: int = 0
var jump_buffer: int = 0

const ACCEL: float = 2
const DECEL: float = 1
const BRAKE_DECEL: float = 4
const MAX_BRAKE_DECEL: float = 16

var jumping: bool = false
var alive: bool = true

var spawn: Vector2

const JUMPING_GRAVITY: float = 7
const FALLING_GRAVITY: float = 10

var held_item: CharacterBody2D

func get_max_speed():
	return MAX_SPEED

func get_jump_height():
	return JUMP_HEIGHT

func get_my_gravity():
	return JUMPING_GRAVITY if jumping else FALLING_GRAVITY

var stick: int = 0
var target_scale: float = 1

const HEAD_TARGET_DEFAULT: float = -11

const death_speed: float = 4

func die():
	alive = false
	velocity.y /= 16
	
	$TweezerAnim.play("Grab", -1, death_speed)
	
	%Head.frame = 1
	
	velocity = Vector2.ZERO
	
	$Error.play()

func respawn():
	alive = true
	
	%Head.frame = 0

func goto_spawn():
	set_deferred("global_position", spawn)
	
	$TweezerAnim.play("Drop", -1, death_speed)

func hitToEleven():
	if $PlatformChecker.is_colliding():
		print($PlatformChecker.get_collider())
		if $PlatformChecker.get_collider() is CrankPlatform:
			print($PlatformChecker.get_collider().direction * 500)
			$PlatformChecker.get_collider().shake_interval_total = 200
			velocity = ($PlatformChecker.get_collider().direction + Vector2(0, -0.5)) * 500 * $PlatformChecker.get_collider().speed_multiplyer
			velocity.x = abs(velocity.x) * target_scale
			
			fly_frames = 120
		
		elif "direction" in $PlatformChecker.get_collider():
			print($PlatformChecker.get_collider().direction)
			velocity = ($PlatformChecker.get_collider().direction + Vector2(0, -0.5)) * 500 * $PlatformChecker.get_collider().speed_multiplyer
			velocity.x = abs(velocity.x) * target_scale
			
			fly_frames = 120
			

var fly_frames: int = 0

func _ready() -> void:
	spawn = global_position
	
	CrankManager.CrankedTo11.connect(hitToEleven)

var engine_pitch: float = 0

var pickup_cooldown: int = 0

func _physics_process(delta: float) -> void:
	if !alive:
		$SpriteRoot.rotation_degrees = lerpf($SpriteRoot.rotation_degrees, 0, 0.05)
		$EngineRun.pitch_scale = lerpf($EngineRun.pitch_scale, 0, 0.1)
		
		return
	
	stick = Input.get_axis("left", "right")
	
	if $DeathChecker.get_overlapping_bodies() != []:
		die()
		return
	
	if (!$GoopChecker.is_colliding() or fly_frames > 0) and !Input.is_action_pressed("brake"):
		if stick == 0  and is_on_floor():
			velocity.x = move_toward(velocity.x, 0, DECEL)
			engine_pitch = remap(abs(velocity.x), 0, MAX_SPEED, 0, 1)
		
		elif stick != 0 and is_on_floor():
			velocity.x = move_toward(velocity.x, get_max_speed() * stick, ACCEL)
			engine_pitch = remap(abs(velocity.x), 0, MAX_SPEED, 0, 1)
	
	elif $GoopChecker.is_colliding() and !Input.is_action_pressed("brake"):
		if stick == 0  and is_on_floor():
			velocity.x = move_toward(velocity.x, 0, DECEL / 4)
			engine_pitch = remap(abs(velocity.x), 0, MAX_SPEED, 0, 1)
		
		elif stick != 0 and is_on_floor():
			velocity.x = move_toward(velocity.x, get_max_speed() * stick, ACCEL / 4)
			engine_pitch = remap(abs(velocity.x), 0, MAX_SPEED, 0, 1)
	
	if is_on_floor() and Input.is_action_pressed("brake") and !$GoopChecker.is_colliding():
		if abs(velocity.x) > MAX_SPEED: velocity.x = move_toward(velocity.x, 0, MAX_BRAKE_DECEL)
		velocity.x = move_toward(velocity.x, 0, BRAKE_DECEL)
		engine_pitch = 0
		
		if (abs(velocity.x) > 5):
			if !$Brakes.playing:
				$Brakes.play()
		
		else: $Brakes.stop()
	
	else: $Brakes.stop()
	
	$CrateChecker.target_position.x = 32 * target_scale
	
	if held_item != null:
		held_item.set_deferred("global_position", global_position + Vector2(24 * sign(target_scale), 0))
		
		if Input.is_action_just_pressed("interact"):
			held_item.velocity = velocity
			
			held_item.set_deferred("global_position", global_position + Vector2(24 * sign(target_scale), 0))
			
			held_item = null
			pickup_cooldown = 30
	
	fly_frames -= 1
	pickup_cooldown -= 1
	
	$SpriteRoot.rotation_degrees = lerpf($SpriteRoot.rotation_degrees, stick * 30, 0.05)
	%Head.position.y = lerpf(%Head.position.y, HEAD_TARGET_DEFAULT, 0.05)
	
	$SpriteRoot/Wheel/GoopSlide.emitting = $GoopChecker.is_colliding()
	
	if is_on_floor() and !Input.is_action_pressed("brake"):
		%Wheel.global_rotation_degrees += velocity.x / 16
	
	if (velocity.x < 0):
		target_scale = -1
	
	elif (velocity.x > 0):
		target_scale = 1
	
	$SpriteRoot.scale.x = lerpf($SpriteRoot.scale.x, target_scale, 0.1)
	
	if velocity.y < 0:
		%Head.position.y = -8
	
	if is_on_floor(): coyote_frames = 30
	if Input.is_action_just_pressed("jump"): jump_buffer = 30
	
	velocity.y += get_my_gravity()
	
	if coyote_frames > 0 and jump_buffer > 0:
		velocity.y = -get_jump_height()
		coyote_frames = 0
		jump_buffer = 0
		jumping = true
		
		$Jump.play()
	
	if !Input.is_action_pressed("jump") or is_on_floor():
		jumping = false
	
	coyote_frames -= 1
	jump_buffer -= 1
	
	$EngineRun.pitch_scale = lerpf($EngineRun.pitch_scale, engine_pitch, 0.05)
	
	move_and_slide()
