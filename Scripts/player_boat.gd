extends CharacterBody2D
@onready var player_boat: CharacterBody2D = $"."


@export var speed = 300.0
@export var acceleration = 3.5
#movement of the player
func _physics_process(delta: float) -> void:
	
	var direction = Vector2(Input.get_axis("rotate_left","rotate_right"),Input.get_axis("move_fwd","move_bwd"))
	#sliding movemnent
	velocity = lerp(velocity, direction * speed, delta * acceleration)
	move_and_slide()
	
	if Input.is_action_pressed("rotate_right"):
		player_boat.rotation_degrees = 90
	if Input.is_action_pressed("move_bwd"):
		player_boat.rotation_degrees = 180
	elif Input.is_action_pressed("rotate_left"):
		player_boat.rotation_degrees = 270
	elif Input.is_action_pressed("move_fwd"):
		player_boat.rotation_degrees = 0
