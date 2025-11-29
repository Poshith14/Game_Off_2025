extends Sprite2D
@onready var rotator: Sprite2D = $"."


func _physics_process(delta: float) -> void:
	if Input.is_action_pressed("turn_rotator_right"):
		rotator.rotation_degrees += 0.75
	elif Input.is_action_pressed("turn_rotator_left"):
		rotator.rotation_degrees -= 0.75
