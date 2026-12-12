extends VBoxContainer

const settings: LabelSettings = preload("res://level_select_text.tres")

func _ready() -> void:
	for i in range(3):
		var label: Label = Label.new()
		
		label.text = "EXPERIMENT %s: %s" % [i + 1, LevelManager.level_names[i]]
		label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		label.label_settings = settings
		label.size_flags_horizontal = Control.SIZE_SHRINK_CENTER | Control.SIZE_EXPAND
		add_child(label)
		
		labels.append(label)
	
	$Pointers.width = labels[0].size.x
	$Pointers.global_position = labels[0].global_position + (labels[0].size / 2)

var selection: int = 0

var labels: Array[Label]

func _physics_process(delta: float) -> void:
	selection = CrankManager.crank_value
	var current_label: Label
	current_label = labels[selection]
	
	$Pointers.width = current_label.size.x
	$Pointers.global_position = $Pointers.global_position.lerp(current_label.global_position + (current_label.size / 2), 0.05)
	
	if Input.is_action_just_pressed("jump"):
		process_mode = Node.PROCESS_MODE_DISABLED
		LoadManager.start_loading("res://level%s.tscn" % [selection + 1])
