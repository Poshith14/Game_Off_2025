extends Node3D

@onready var ship: RigidBody3D = $Ship
@onready var label_3d: Label3D = $"Rabbit-402/Actionable/Label3D"
@onready var puzzle: Node2D = $CanvasLayer/Puzzle
@onready var canvas_layer: CanvasLayer = $CanvasLayer
@onready var puzzle_hotspot: Area3D = $Hotspots/PuzzleHotspot

func _ready():
	# Connect once safely
	if puzzle.has_signal("puzzle_done"):
		puzzle.connect("puzzle_done", Callable(self, "_on_puzzle_done"))


func _on_actionable_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		label_3d.visible = true

func _on_actionable_body_exited(body: Node3D) -> void:
	if body.is_in_group("player"):
		label_3d.visible = false


func open_task():
	canvas_layer.visible = true
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)


func _on_puzzle_hotspot_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		open_task()
	


func _on_puzzle_done():
	canvas_layer.visible = false
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
