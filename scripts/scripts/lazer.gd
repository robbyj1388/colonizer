extends Area2D

# Set speed when called in otherscripts
@export var SPEED = null

func start(_position, _direction):
	rotation = _direction
	position = _position

func _physics_process(delta):
	global_position += -Vector2(0, SPEED).rotated(rotation)



# Delete lazer when off screen
func _on_visible_on_screen_enabler_2d_screen_exited() -> void:
	queue_free()

# Handle enemy detection
func _on_area_entered(area: Area2D) -> void:
	var target = area
	if target.has_method("take_damage"):
		target.take_damage(1)
	queue_free()
