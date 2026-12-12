extends CanvasLayer

signal LoadEnded
signal LoadStarted

func FadeIn(): $AnimationPlayer.play("in")
func FadeOut(): $AnimationPlayer.play("out")

func _anim_done(anim_name: String):
	if anim_name == "out":
		change_scenes()
	
	elif anim_name == "in":
		LoadEnded.emit()

var loading: bool = false
var loading_scene: String = ""

func change_scenes():
	print(loading_scene)
	var scene: Node = ResourceLoader.load(loading_scene).instantiate()
	
	if scene is Level:
		if scene.gameplay:
			LevelManager.last_level_id = scene.level_index
			LevelManager.last_level_name = scene.level_name
			
			SaveManager.load_save()
			
			LevelManager.Chips = SaveManager.save_file["chips"][scene.level_index]
			SaveManager.save_file["visited_levels"][scene.level_index] = true
			
			SaveManager.save()
			
			LevelManager.timer_running = true
			LevelManager.timer = 0
			
			print("reset the timer!")
		
		else:
			LevelManager.timer_running = false
			
			print(LevelManager.timer)
		
		LevelManager.current_id = scene.level_index
	
	get_tree().change_scene_to_node(scene)
	FadeIn()

func start_loading(to: String):
	LoadStarted.emit()
	loading = true
	loading_scene = to
	FadeOut()

func _ready() -> void:
	$AnimationPlayer.animation_finished.connect(_anim_done)
