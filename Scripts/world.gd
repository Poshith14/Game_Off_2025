extends Node3D

@onready var ship: RigidBody3D = $Ship
@onready var label_3d: Label3D = $Label3D
@onready var puzzle: Node2D = $CanvasLayer/Puzzle
@onready var canvas_layer: CanvasLayer = $CanvasLayer
@onready var puzzle_hotspot: Area3D = $Hotspots/PuzzleHotspot
@onready var actionable: Area3D = $"Rabbit-402/Actionable"
@onready var actionable_2: Area3D = $"Rabbit-402/Actionable2"
@onready var end_screen: CanvasLayer = $"end screen"

var puzzle_scene := preload("res://Scenes/puzzle.tscn")
var current_puzzle: Node2D = null
var player_in_area = false
var timer_start = false

#func _ready():
	# Connect once safely
	#if puzzle.has_signal("puzzle_done"):
		#puzzle.connect("puzzle_done", Callable(self, "_on_puzzle_done"))


func _on_actionable_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		label_3d.visible = true

func _on_actionable_body_exited(body: Node3D) -> void:
	if body.is_in_group("player"):
		label_3d.visible = false


func open_task():
	# Delete old puzzle if still hanging around
	if current_puzzle and is_instance_valid(current_puzzle):
		current_puzzle.queue_free()

	# Instance new puzzle
	current_puzzle = puzzle_scene.instantiate()
	canvas_layer.add_child(current_puzzle)

	# Connect its signal (fresh every time)
	current_puzzle.puzzle_done.connect(_on_puzzle_done)

	canvas_layer.visible = true
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)


func _on_puzzle_hotspot_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		open_task()
	


func _on_puzzle_done():
	canvas_layer.visible = false
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	puzzle_hotspot.queue_free()
	actionable.queue_free()
	actionable_2.monitoring = true


func _on_actionable_2_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		player_in_area = true


func _on_actionable_2_body_exited(body: Node3D) -> void:
	if body.is_in_group("player"):
		player_in_area = false
		
func _process(delta: float) -> void:
	if player_in_area and not timer_start and Input.is_action_just_pressed("Interact"):
		quit_timer_start()
	
func quit_timer_start():
	timer_start = true
	await get_tree().create_timer(10).timeout
	end_screen.visible = true
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)


func _on_button_pressed() -> void:
	get_tree().quit()
