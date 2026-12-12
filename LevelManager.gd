extends Node

var timer_running: bool = false
var timer: float = 0
var current_id: int = 0

var last_level_id: int = 0
var last_level_number: int:
	get(): return last_level_id + 1
var last_level_name: String = "TEST LEVEL"

const LevelNames: Array[String] = [
	"INTRODUCTION",
	"MYSTERIOUS GOOP",
	"THE GREAT ESCAPE"
]

const Levels: Array[String] = [
	"res://level1.tscn",
	"res://level2.tscn",
	"res://level3.tscn",
	"res://final_cutscene.tscn"
]

const Records: Array[int] = [
	45000, 36000, 46000
]

var timer_ms: int:
	get():
		return ceil(timer * 1000)

func _physics_process(delta: float) -> void:
	if timer_running:
		timer += delta

func format_time(inp: int):
	var ms: int = inp % 1000
	var sec: int = (inp / 1000) % 60
	var minutes: int = (inp / 60000) % 60
	
	var real_ms: String = str(ms).pad_zeros(3)
	var real_sec: String = str(sec).pad_zeros(2)
	var real_min: String = str(minutes).pad_zeros(2)
	
	return "%s:%s" % [real_min, real_sec]

var Chips: Array = [
	false, false, false
]

signal GotChip(number: int)

func got_chip(number: int):
	Chips[number] = true
	GotChip.emit(number)
