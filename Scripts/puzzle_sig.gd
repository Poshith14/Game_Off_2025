extends Node2D

signal puzzle_done

@onready var control: Control = $Control

func _ready():
	# Ensure child connects to us correctly
	if control.has_signal("task_done"):
		control.connect("task_done", Callable(self, "_on_task_done"))

func _on_task_done():
	emit_signal("puzzle_done")
