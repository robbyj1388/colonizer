extends Button


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_pressed() -> void:
	# Clean up 2d scene
	for node in get_tree().get_nodes_in_group("enemies"):
		node.queue_free()
	for node in get_tree().get_nodes_in_group("lazers"):
		node.queue_free()
	# Reset player
	PLAYERDATA.health = 0
	PLAYERDATA.speed = 300.0
	PLAYERDATA.can_upgrade = false
	get_tree().change_scene_to_file("res://scenes/game.tscn")
