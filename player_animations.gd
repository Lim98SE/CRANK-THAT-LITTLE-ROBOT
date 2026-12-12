extends AnimationPlayer

var good_ending: bool = true

func _ready() -> void:
	SaveManager.load_save()
	
	print(SaveManager.save_file["chips"])

	for b in SaveManager.save_file["chips"]:
		print(b, b == [true, true, true])
		if b != [true, true, true]:
			good_ending = false
			break
	
	if good_ending:
		play("good_end")
	
	else:
		play("bad_end")

func goto_good_ending():
	LoadManager.start_loading("res://good_ending.tscn")

func goto_bad_ending():
	LoadManager.start_loading("res://bad_ending.tscn")
