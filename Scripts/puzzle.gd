extends Control
@onready var wf_q: ColorRect = $"WF Q"
@onready var wf_a: ColorRect = $"WF A"
@onready var h_slider: HSlider = $HSlider
@onready var rotator: Sprite2D = $rotator


func _ready() -> void:
	wf_q.material.set_shader_parameter('amplitude', snapped(randf_range(0.5, 1.0),0.001))
	print(wf_q.material.get_shader_parameter('amplitude'))
	wf_q.material.set_shader_parameter('lines',randi_range(120, 360))
	print(wf_q.material.get_shader_parameter('lines'))
	

func _on_h_slider_value_changed(value: float) -> void:
	var value_q = wf_q.material.get_shader_parameter('amplitude')
	wf_a.material.set_shader_parameter('amplitude',value) #sets amp acc to slider
	
	#checks the value of question amplitude. If true, answer amp is correct
	if wf_a.material.get_shader_parameter('amplitude') >= value_q-0.005 and wf_a.material.get_shader_parameter('amplitude') <= value_q+0.005:
		await get_tree().create_timer(1.5).timeout
		wf_a.material.set_shader_parameter('amplitude',value_q)
		h_slider.editable = false
		
	
		
	print(wf_a.material.get_shader_parameter('amplitude'))

func _process(_delta: float) -> void:
	if Input.is_action_pressed("turn_rotator_right"):
		rotator.rotation_degrees += 1
	elif Input.is_action_pressed("turn_rotator_left"):
		rotator.rotation_degrees -= 1
	wf_a.material.set_shader_parameter('lines', (int(abs(rotator.rotation_degrees))))
	print(wf_a.material.get_shader_parameter('lines'))
	
	#checks if lines equal to rotation value
	if wf_q.material.get_shader_parameter('lines') == int(abs(rotator.rotation_degrees)):
		self.process_mode = Node.PROCESS_MODE_DISABLED #pausing the whole node and not letting to set the slider after setting the rotator
		
