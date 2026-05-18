extends Area2D
@onready var wave = get_tree().get_first_node_in_group('wave')
@onready var collision_shape: CollisionShape2D = $CollisionShape2D
var triggered = false


func _on_body_entered(body: Node2D) -> void:
		if PLAYERDATA.can_upgrade:
			PLAYERDATA.can_upgrade = false
			# Clean up 2d scene
			for node in get_tree().get_nodes_in_group("enemies"):
				node.queue_free()
			for node in get_tree().get_nodes_in_group("lazers"):
				node.queue_free()
			body.queue_free()
			# switch to 3d scene
			get_tree().change_scene_to_file("res://scenes/station_3d.tscn")
			# click to activate looking with mouse
			simulate_click()
	
func simulate_click():
	var a = InputEventMouseButton.new()
	a.button_index = MOUSE_BUTTON_LEFT
	a.pressed = true
	Input.parse_input_event(a)
	
	# Release
	var release = InputEventMouseButton.new()
	release.button_index = MOUSE_BUTTON_LEFT
	release.pressed = false
	Input.parse_input_event(release)
