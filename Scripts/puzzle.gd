extends Control

signal task_done

@onready var wf_q: ColorRect = $"WF Q"
@onready var wf_a: ColorRect = $"WF A"
@onready var h_slider: HSlider = $HSlider
@onready var rotator: Sprite2D = $rotator
@onready var puzzle: Node2D = $".."
@onready var oscilloscope_1: Sprite2D = $"../Oscilloscope1"
@onready var oscilloscope_2: Sprite2D = $"../Oscilloscope2"


func _ready():
	wf_q.material.set_shader_parameter("amplitude", snapped(randf_range(0.5, 1.0), 0.001))
	wf_q.material.set_shader_parameter("lines", randi_range(120, 360))


func _on_h_slider_value_changed(value: float) -> void:
	var target_amp = wf_q.material.get_shader_parameter("amplitude")
	wf_a.material.set_shader_parameter("amplitude", value)

	if abs(value - target_amp) <= 0.005:
		await get_tree().create_timer(1.5).timeout
		wf_a.material.set_shader_parameter("amplitude", target_amp)
		h_slider.editable = false
		oscilloscope_1.visible = true


func _process(_delta: float) -> void:
	if Input.is_action_pressed("turn_rotator_right"):
		rotator.rotation_degrees += 1
	elif Input.is_action_pressed("turn_rotator_left"):
		rotator.rotation_degrees -= 1

	wf_a.material.set_shader_parameter("lines", int(abs(rotator.rotation_degrees)))

	var target_lines = wf_q.material.get_shader_parameter("lines")
	var target_amp = wf_q.material.get_shader_parameter("amplitude")
	var user_lines = int(abs(rotator.rotation_degrees))
	var user_amp = wf_a.material.get_shader_parameter("amplitude")

	if user_lines == target_lines and user_amp == target_amp:
		oscilloscope_2.visible = true
		self.process_mode = Node.PROCESS_MODE_WHEN_PAUSED
		await get_tree().create_timer(1).timeout
		emit_signal("task_done")
		puzzle.visible = false
