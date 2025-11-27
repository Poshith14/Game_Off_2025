extends Control

@onready var play: Button = $Play
@onready var credits: Button = $Credits
@onready var exit: Button = $Exit



func _on_play_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/world.tscn")

func _on_exit_pressed() -> void:
	get_tree().quit()
