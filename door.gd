extends StaticBody2D

@export var channel: int = 0
@export var countdown_time: float = 3
@export var timed: bool = true

var closed: bool = true

func close():
	$Sprite.frame = 0
	
	closed = true
	
	$Close.play()

func open():
	$Sprite.frame = 1
	$CollisionShape2D.set_deferred("disabled", true)
	
	if timed:
		$Countdown.start()
	
	$Open.play()
	
	closed = false

func _ready() -> void:
	$Countdown.timeout.connect(close)
	$Countdown.wait_time = countdown_time
	
	WireManager.WireChanged.connect(wire_changed)
	
	CrankManager.StartCranking.connect(func(): process_mode = Node.PROCESS_MODE_DISABLED)
	CrankManager.StopCranking.connect(func(): process_mode = Node.PROCESS_MODE_INHERIT)

func wire_changed(wc: int, value: bool):
	if wc == channel and value:
		open()

func _physics_process(delta: float) -> void:
	$ProgressBar.value = $Countdown.time_left / $Countdown.wait_time
	
	var player_inside: bool = false
	
	if !timed and WireManager.Wires[channel] == false and !closed: close()
	
	for body in $PlayerChecker.get_overlapping_bodies():
		if body is Player:
			player_inside = true
		
	if closed and !player_inside:
		$CollisionShape2D.set_deferred("disabled", false)
