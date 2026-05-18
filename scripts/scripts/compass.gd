extends Sprite2D

@onready var station = get_tree().get_first_node_in_group("upgrade_station")
@onready var wave = get_tree().get_first_node_in_group('wave')
@onready var camera = get_viewport().get_camera_2d()  # get the active Camera2D

# Distance to stop before reaching the station
const STOP_DISTANCE := 100.0

func _process(delta: float) -> void:
	if PLAYERDATA.can_upgrade:
		visible = true
	else:
		visible = false
	
	if not station or not camera:
		return
	
	# Vector toward the station
	var direction = (station.global_position - global_position)
	var distance = direction.length()
	
	# Only move if we are farther than STOP_DISTANCE
	if distance > STOP_DISTANCE:
		var move_vector = direction.normalized() * 1000 * delta
		# Make sure we don't overshoot
		if move_vector.length() > distance - STOP_DISTANCE:
			move_vector = direction.normalized() * (distance - STOP_DISTANCE)
		global_position += move_vector
	
	# Rotate to face the station
	look_at(station.global_position)
	rotation_degrees += 180
	
	# Clamp arrow to camera bounds
	var screen_rect = Rect2(
		camera.global_position - camera.zoom * camera.get_viewport_rect().size * 0.5,
		camera.zoom * camera.get_viewport_rect().size
	)
	global_position.x = clamp(global_position.x, screen_rect.position.x, screen_rect.position.x + screen_rect.size.x)
	global_position.y = clamp(global_position.y, screen_rect.position.y, screen_rect.position.y + screen_rect.size.y)
