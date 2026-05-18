extends CharacterBody2D
@onready var input_timer: Timer = $InputTimer
@onready var marker: Marker2D = $Marker2D
@onready var hurt_box: Area2D = $HurtBox
const LAZER = preload('res://scenes/lazer.tscn')
var INPUT_TIME_DURATION_SECONDS = .5
@export var SPEED = PLAYERDATA.speed
@export var LAZER_SPEED = SPEED/16
var can_shoot = true
var health = PLAYERDATA.health

signal took_damage(amount: int) 

func _ready():
	input_timer.wait_time = INPUT_TIME_DURATION_SECONDS
	pass

func _physics_process(delta: float) -> void:
	# Inputs
	var direction = Vector2(
		Input.get_axis("move_left", "move_right"),
		Input.get_axis("move_forward", "move_backward")
	)
	
	if Input.is_action_pressed('shoot_lazer'):
		if can_shoot:
			input_timer.start()
			shoot()

	# Movement
	look_at(get_global_mouse_position())
	rotation_degrees += 90 # align to mouse
	velocity += direction * SPEED * delta
	var collision = move_and_collide(velocity * delta)
	
func _on_input_timer_timeout() -> void:
	can_shoot = true
	
func shoot() -> void:
	var lazer = LAZER.instantiate()
	# don't detect player layer
	lazer.set_collision_layer_value(3, false)
	lazer.set_collision_mask_value(1, false)
	# move lazer
	lazer.SPEED = LAZER_SPEED
	lazer.start(marker.global_position, rotation)
	get_tree().root.add_child(lazer)
	can_shoot = false

func death():
	queue_free()
	get_tree().change_scene_to_file("res://scenes/death_screen.tscn")


func _on_hurt_box_took_damage(area: Variant) -> void:
	if area.is_in_group("enemies"):
		took_damage.emit(1)
	elif area.is_in_group("lazers"):
		took_damage.emit(1)
