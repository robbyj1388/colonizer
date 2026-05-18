extends Area2D

signal took_damage(area)

func _on_area_entered(area: Area2D) -> void:
	took_damage.emit(area)
