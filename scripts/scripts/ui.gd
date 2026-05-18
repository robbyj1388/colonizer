extends CanvasLayer
@onready var wave: ProgressBar = $MarginContainer/Wave
var wave_level = 50

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func add_progress():
	wave.value += wave_level
	if wave.value >= wave.max_value:
		PLAYERDATA.can_upgrade = true
		wave.value = 0
		wave_level -= wave_level / 2
