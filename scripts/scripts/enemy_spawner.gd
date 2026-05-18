extends Node
@onready var ui = get_node('/root/UI')
@onready var timer: Timer = $Timer
const TIMER_DURATION_SECONDS = 1
var enemies = []

func _ready() -> void:
	randomize()
	enemies = load_enemies()
	timer.wait_time = TIMER_DURATION_SECONDS
	timer.start()

func _on_timer_timeout() -> void:
	var enemy = enemies[randi_range(0,enemies.size()-1)].instantiate()
	# Add to the root so it stays in the world independent of the player
	enemy.connect('died', ui, 'add_progress')
	get_parent().add_child(enemy)

func load_enemies():
	var enemies = []
	var dir = DirAccess.open("res://scenes/enemies")

	if dir:
		dir.list_dir_begin()
		var file_name = dir.get_next()

		while file_name != "":
			if !dir.current_is_dir() and file_name.ends_with(".tscn"):
				var path = "res://scenes/enemies/" + file_name
				enemies.append(load(path))
			file_name = dir.get_next()

		dir.list_dir_end()

	return enemies
