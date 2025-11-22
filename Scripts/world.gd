extends Node3D
@onready var ship: RigidBody3D = $Ship
@onready var label_3d: Label3D = $"Rabbit-402/Actionable/Label3D"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_actionable_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		label_3d.visible = true
		if Input.is_action_pressed("Interact"):
			label_3d.queue_free()


func _on_actionable_body_exited(body: Node3D) -> void:
	if body.is_in_group("player"):
		label_3d.visible = false
