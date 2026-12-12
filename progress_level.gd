extends PanelContainer

@export var index: int = 0

func _ready() -> void:
	SaveManager.load_save()
	
	print(index)
	
	%LevelIndex.text = "EXPERIMENT %s" % (index + 1)
	
	if SaveManager.save_file["visited_levels"][index] == false:
		modulate = Color("#202020")
		%LevelName.text = "?????"
		
		for i in range(3):
			%Chips.get_child(i).modulate = Color("#00000080")
		
		%LevelTime.text = "NOT PLAYED"
			
		return
	
	if SaveManager.save_file["beaten_levels"][index] == true:
		%LevelTime.text = "RECORD: %s" % LevelManager.format_time(SaveManager.save_file["records"][index])
	
	else:
		%LevelTime.text = "NOT PLAYED"

	%LevelName.text = LevelManager.LevelNames[index]
	
	for i in range(3):
		if SaveManager.save_file["chips"][index][i]:
			%Chips.get_child(i).modulate = Color("#FFFFFF")
			if randi_range(0, 1) == 0:
				%Chips.get_child(i).play()
			
			else:
				%Chips.get_child(i).play_backwards()
				
			%Chips.get_child(i).frame = randi_range(0, 14)
		
		else:
			%Chips.get_child(i).modulate = Color("#00000080")
