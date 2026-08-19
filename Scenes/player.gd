extends Node2D
@export var speed = 400
	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	position = Vector2(100,200)
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	look_at(get_global_mouse_position())
	var input_direction = Input.get_vector("Left", "Right", "Up", "Down")
	position += input_direction*speed*delta
