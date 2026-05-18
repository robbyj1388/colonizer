extends Path2D
@onready var timer: Timer = $Timer
@onready var ui = get_parent().get_parent().get_parent().get_node('UI')
@onready var mob_spawn_location: PathFollow2D = $MobSpawnLocation
@export var enemies: Array[PackedScene] = []
@export var spawn_timer_duration_seconds = 1.0

func _ready() -> void:
	randomize()
	timer.wait_time = spawn_timer_duration_seconds
	timer.start()
	
# Keep aligned with camera
func _process(delta: float) -> void:
	global_rotation = 0.0 # Keeps rotation locked regardless of parent

func _on_timer_timeout() -> void:
	var enemy = enemies[randi_range(0,enemies.size()-1)].instantiate()
	# Choose a random location on Path2D.
	mob_spawn_location.progress_ratio = randf()

	# Set the mob's position to the random location.
	enemy.global_position = mob_spawn_location.global_position

	# Set the mob's direction perpendicular to the path direction.
	var direction = mob_spawn_location.rotation + PI / 2

	# Add some randomness to the direction.
	direction += randf_range(-PI / 4, PI / 4)
	enemy.rotation = direction

	# Spawn the mob by adding it to the root
	get_tree().get_root().add_child(enemy)

	# Connect the enemy's "died" signal to your UI progress bar
	enemy.connect("died", Callable(ui, "add_progress"))
