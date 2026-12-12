extends Label

@export var before: String
@export_enum("last_level_number", "last_level_name") var prop_name: String
@export var after: String

func _ready() -> void:
	text = "%s%s%s" % [before, LevelManager.get(prop_name), after]
