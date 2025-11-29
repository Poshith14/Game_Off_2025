extends RigidBody3D
@onready var actionable_finder: Area3D = $ActionableFinder

var mouse_movement = Vector2()
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("Interact"):
		var actionables = actionable_finder.get_overlapping_areas()
		if actionables.size() > 0:
			actionables[0]._action()
	if event is InputEventMouseMotion:
		mouse_movement -= event.relative
		

func _physics_process(delta: float) -> void:
	if mouse_movement != Vector2():
		$H.rotation_degrees.y += mouse_movement.x
		$H/V.rotation_degrees.x += -mouse_movement.y
		if $H/V.rotation_degrees.x <= -30:
			$H/V.rotation_degrees.x = -30
		if $H/V.rotation_degrees.x >= 0:
			$H/V.rotation_degrees.x = 0
		mouse_movement = Vector2()
		
		
	if Input.is_action_pressed("move_fwd"):
		apply_central_force(global_transform.basis * (Vector3.FORWARD * -20))
		if Input.is_action_pressed("rotate_left"):
			apply_torque(Vector3(0,1,0))
		if Input.is_action_pressed("rotate_right"):
			apply_torque(Vector3(0,-1,0))
	elif Input.is_action_pressed("move_bwd"):
		apply_central_force(global_transform.basis * (Vector3.BACK * -10))
		if Input.is_action_pressed("rotate_left"):
			apply_torque(Vector3(0,1,0))
		if Input.is_action_pressed("rotate_right"):
			apply_torque(Vector3(0,-1,0))
			
	if $Floaty.global_transform.origin.y <= 0:
		apply_force(Vector3.UP*20*-$Floaty.global_transform.origin, $Floaty.global_transform.origin-global_transform.origin)
	if $Floaty2.global_transform.origin.y <= 0:
		apply_force(Vector3.UP*20*-$Floaty2.global_transform.origin, $Floaty2.global_transform.origin-global_transform.origin)
	if $Floaty3.global_transform.origin.y <= 0:
		apply_force(Vector3.UP*20*-$Floaty3.global_transform.origin, $Floaty3.global_transform.origin-global_transform.origin)
	if $Floaty4.global_transform.origin.y <= 0:
		apply_force(Vector3.UP*20*-$Floaty4.global_transform.origin, $Floaty4.global_transform.origin-global_transform.origin)
