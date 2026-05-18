extends Node2D

@onready var player = get_tree().get_first_node_in_group("player")
@onready var life: Sprite2D = $life

@export var lives = PLAYERDATA.health
var life_icons = []

func _ready() -> void:
	# Create life icons
	for i in range(lives):
		var copy = life.duplicate()
		copy.position.x += i * 100 # spacing
		add_child(copy)
		life_icons.append(copy)
	
	life.visible = false
	
	if player:
		player.took_damage.connect(_on_player_took_damage)

func _on_player_took_damage(amount: int):
	PLAYERDATA.health -= amount
	# Remove one UI life icon
	if life_icons.size() > 0:
		var icon = life_icons.pop_back()
		icon.queue_free()

	# Kill player if no lives left
	if PLAYERDATA.health < 0:
		player.death()
		
