extends VBoxContainer

const items: Array[String] = [
	"MAIN MENU",
	"RETRY",
]

var selected: int = 0
var can_select: bool = true

func _ready() -> void:
	CrankManager.CrankedTo11.connect(func():
		if !can_select: return
		can_select = false
		LoadManager.start_loading(LevelManager.Levels[LevelManager.last_level_id + 1])
		)

func _physics_process(delta: float) -> void:
	if !can_select: return
	
	selected = CrankManager.crank_value
	
	for i in range(3):
		var select_index: int = (i - 1) + selected
		
		if select_index <= -1 or select_index >= len(items):
			get_child(i).text = ""
		
		else:
			get_child(i).text = items[select_index]
		
		#get_child(i).text = str(select_index)
	
	if Input.is_action_just_pressed("jump"):
		can_select = false
		
		var selected_option: String = items[selected]
		
		match selected_option:
			"MAIN MENU":
				LoadManager.start_loading("res://menu.tscn")
