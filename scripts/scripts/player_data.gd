extends Node

@export var speed = 300.0
var health = 0
var can_upgrade = false

# --- UPGRADES ---
func upgrade_speed(amount):
	speed += amount

func upgrade_health(amount):
	health += amount
	print(health)
