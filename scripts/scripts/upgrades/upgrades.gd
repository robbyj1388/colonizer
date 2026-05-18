# UpgradeBase.gd
extends Area3D
@export var icon_texture: Texture2D

func _ready() -> void:
	if icon_texture:
		$Sprite3D.texture = icon_texture

func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		queue_free()  # Remove upgrade after pickup
