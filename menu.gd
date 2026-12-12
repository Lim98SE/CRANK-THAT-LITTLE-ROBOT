extends VBoxContainer

const items: Array[String] = [
	"QUIT",
	"SETTINGS",
	"LEVEL SELECT",
]

var selected: int = 0
var can_select: bool = true

func _ready() -> void:
	CrankManager.CrankedTo11.connect(func():
		if !can_select: return
		can_select = false
		LoadManager.start_loading("res://level1.tscn")
		)
	
	SaveManager.load_save()
	
#	disable in final build
##
	#LoadManager.start_loading("res://final_cutscene.tscn")

func _physics_process(delta: float) -> void:
	if !can_select: return
	
	selected = len(items) - CrankManager.crank_value - 1
	
	$Option.text = items[selected]
		
		#get_child(i).text = str(select_index)
	
	if Input.is_action_just_pressed("jump"):
		can_select = false
		
		var selected_option: String = items[selected]
		
		print("option %s" % selected_option)
		
		match selected_option:
			"START FROM LEVEL 1":
				LoadManager.start_loading("res://level1.tscn")
			
			"PROGRESS":
				LoadManager.start_loading("res://progress.tscn")
			
			"LEVEL SELECT":
				LoadManager.start_loading("res://level_select.tscn")
			
			"SETTINGS":
				LoadManager.start_loading("res://settings.tscn")
			
			"QUIT":
				if OS.has_feature("no_quit"): $Nope.play(); can_select = true
				else: get_tree().quit()
