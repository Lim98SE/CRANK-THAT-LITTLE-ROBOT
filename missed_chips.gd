extends Label

func _ready() -> void:
	SaveManager.load_save()
	
	var missed: int = 0
	
	for i in SaveManager.save_file["chips"]:
		missed += i.count(false)
	
	text = "You missed %s chips." % missed
	
	if missed == 1: text = "You missed 1 chip."
