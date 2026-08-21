extends Control

@onready var start_over_button: Button = $CanvasLayer/VBoxContainer/Button
@onready var bg: ColorRect = $CanvasLayer/Background
@onready var vbox: VBoxContainer = $CanvasLayer/VBoxContainer


func _ready() -> void:
	if start_over_button:
		start_over_button.pressed.connect(_on_start_over_pressed)
	
	# Smooth fade-in on appearance
	if bg and vbox:
		bg.modulate.a = 0.0
		vbox.modulate.a = 0.0
		var tween = create_tween()
		tween.tween_property(bg, "modulate:a", 1.0, 0.35)
		tween.parallel().tween_property(vbox, "modulate:a", 1.0, 0.35)


func _on_start_over_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/level.tscn")
