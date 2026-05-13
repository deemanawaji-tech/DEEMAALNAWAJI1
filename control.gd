extends Control

@onready var button = $TextureButton

func _ready():
	button.visible = false

func show_win_screen():
	button.visible = true

func _on_texture_button_pressed():
	# الانتقال للمرحلة الثانية
	get_tree().change_scene_to_file("res://world02.tscn")
