extends Area2D
@onready var player = get_tree().get_first_node_in_group("player")
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
const SPEED = 50.0
var dead = false

signal died()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	if dead:
		return
	if player: 
		var direction = (player.global_position - global_position).normalized()
		global_position += direction * SPEED * delta

# Handle player characterbody2d
func _on_body_entered(body: Node2D) -> void:
	death()

# Handle Lazers
func take_damage(amount: int) -> void:
	death()


func death() -> void:
	emit_signal("died")
	collision_layer = 0
	collision_mask = 0 
	set_physics_process(false)
	# Play animation
	animated_sprite.play('death')
	await animated_sprite.animation_finished
	queue_free()
