extends "res://scripts/upgrades/upgrades.gd"
@onready var proto_controller: CharacterBody3D = $"../../ProtoController"

@export var speed_increase= PLAYERDATA.speed * 1.1

func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		PLAYERDATA.upgrade_speed(speed_increase)
		queue_free()
		proto_controller.release_mouse()
		Input.warp_mouse(get_viewport().size / 3)
		get_tree().change_scene_to_file("res://scenes/game.tscn")
		
