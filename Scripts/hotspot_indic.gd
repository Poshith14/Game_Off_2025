extends Sprite3D

@export var player: Node3D          # drag your player into this in the inspector
@export var max_distance := 20.0    # distance where sprite is full size
@export var min_scale := 0.2        # smallest allowed size
@export var max_scale := 1.0        # largest allowed size

func _process(delta: float) -> void:
	if not player:
		return

	var distance = global_position.distance_to(player.global_position)

	# Normalize the distance to a 0→1 scale
	var t = clamp(distance / max_distance, 0.0, 1.0)

	# Invert it so closer = smaller
	var scale_value = lerp(min_scale, max_scale, t)

	scale = Vector3(scale_value, scale_value, scale_value)
