extends VBoxContainer

var selected: int = 0

var levels: Array[PanelContainer] = []

func _ready() -> void:
	for i in get_children():
		if i is PanelContainer:
			levels.append(i)

var can_select: bool = true

func _physics_process(delta: float) -> void:
	if !can_select: return
	
	selected = CrankManager.crank_value
	
	$Pointers.global_position = levels[selected].global_position + (levels[selected].size / 2)
	$Pointers.width = levels[selected].size.x
	
	if Input.is_action_just_pressed("jump"):
		if SaveManager.save_file["visited_levels"][selected] == true:
			can_select = false
			LoadManager.start_loading(LevelManager.Levels[selected])
		
		else:
			$Nope.play()
