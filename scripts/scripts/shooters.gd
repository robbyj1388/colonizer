extends Area2D
@onready var player = get_tree().get_first_node_in_group("player")
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var marker: Marker2D = $Marker2D
@onready var timer: Timer = $Timer
const LAZER = preload('res://scenes/lazer.tscn')
@export var SPEED = 50.0
@export var LAZER_SPEED = SPEED/16
@export var TIMER_DURATION_SECONDS = 1
var dead = false

signal died()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer.wait_time = TIMER_DURATION_SECONDS
	timer.start()
	
func _physics_process(delta: float) -> void:
	if dead:
		return
	if player: 
		var direction = (player.global_position - global_position).normalized()
		look_at(player.global_position)
		rotation_degrees += 90 # align with looking at player
		global_position += direction * SPEED * delta

# Shoot lazer at facing direction
func shoot() -> void:
	var lazer =   LAZER.instantiate()
	# move lazer
	lazer.SPEED = LAZER_SPEED
	lazer.start(marker.global_position, rotation)
	get_tree().root.add_child(lazer)
	
# Handle player characterbody2d
func _on_body_entered(body: Node2D) -> void:
	death()

# Handle Lazers
func take_damage(amount: int) -> void:
	death()


func death() -> void:
	died.emit()
	collision_layer = 0
	collision_mask = 0 
	set_physics_process(false)
	# Play animation
	animated_sprite.play('death')
	await animated_sprite.animation_finished
	queue_free()


func _on_timer_timeout() -> void:
	shoot()
