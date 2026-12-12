extends Node2D

var chips: Array[Node]

var is_record: bool = false

func _ready() -> void:
	var idx: int = 0
	
	for i in get_children():
		if i is AnimatedSprite2D: chips.append(i)
	
	for _child in chips:
		get_node("Chip" + str(idx + 1)).modulate = Color("#00000080") if LevelManager.Chips[idx] == false else Color("#FFFFFF")
		idx += 1
	
	for i in chips: i.hide()
	
	for i in range(3):
		var timer: SceneTreeTimer = get_tree().create_timer(1.3 * (i + 1))
		timer.timeout.connect(func(): show_chip(i))
	
	if LevelManager.Chips == [true, true, true]:
		var timer: SceneTreeTimer = get_tree().create_timer(1.3 * (4))
		timer.timeout.connect(func():
			$GotAllChips.play()
			$ConfettiLeft.emitting = true
			$ConfettiRight.emitting = true)
		
		timer = get_tree().create_timer(1.3 * 5)
		timer.timeout.connect(func(): timer_ticking = true)
	
	else:
		var timer: SceneTreeTimer = get_tree().create_timer(1.3 * 4)
		timer.timeout.connect(func(): timer_ticking = true)

func show_chip(chip: int):
	var chip_node: Node2D = get_node("Chip" + str(chip + 1))
	chip_node.show()
	
	chip_node.material.set_shader_parameter("fade_white", 1.0)
	
	var tween: Tween = get_tree().create_tween()
	tween.set_ease(Tween.EASE_OUT)
	tween.set_trans(Tween.TRANS_SINE)
	tween.tween_property(chip_node.material, "shader_parameter/fade_white", 0.0, 0.5)
	tween.play()
	
	if LevelManager.Chips[chip] == true:
		$ChipGot.play()
		$ChipGot.pitch_scale += 0.5
	else:
		$ChipFailure.play()

var time: float = 0

var timer_ticking: bool = false
var timer_ticks: int = 0:
	set(value):
		if value != timer_ticks: $Timer/Tock.play()
		timer_ticks = value

var time_until_next_tick: int = 10

func _physics_process(delta: float) -> void:
	time += delta
	var index: int = 0
	
	for i in chips:
		i.position.y = 136 + (sin((time * 4) + index) * 8)
		index += 1
	
	if timer_ticking:
		time_until_next_tick -= 1
		if time_until_next_tick > 0: return
		time_until_next_tick = 10
		var timer_delta: int = LevelManager.timer_ms - timer_ticks
		
		if timer_delta > 10000:
			timer_ticks = move_toward(timer_ticks, LevelManager.timer_ms, 10000)
		
		elif timer_delta > 1000:
			timer_ticks = move_toward(timer_ticks, LevelManager.timer_ms, 1000)
		
		else:
			timer_ticks = LevelManager.timer_ms
			timer_ticking = false
			
			$Timer.text = LevelManager.format_time(timer_ticks)
			
			if LevelManager.timer_ms > LevelManager.Records[LevelManager.last_level_id]:
				$Timer/DevTime.text = "%s slower than MY time!" % LevelManager.format_time(LevelManager.timer_ms - LevelManager.Records[LevelManager.last_level_id])
			
			else:
				$Timer/DevTime.text = "%s FASTER than MY time! ggs!" % LevelManager.format_time(LevelManager.Records[LevelManager.last_level_id] - LevelManager.timer_ms)
			
			var dev_timer: SceneTreeTimer = get_tree().create_timer(1)
			dev_timer.timeout.connect(func():
				$Timer/DevTime.show()
				$Timer/Tock.play())
			
			if !is_record: return
			
			var timer: SceneTreeTimer = get_tree().create_timer(2)
			timer.timeout.connect(func(): $Timer/Record.show(); $NewRecord.play())

		$Timer.text = LevelManager.format_time(timer_ticks)
