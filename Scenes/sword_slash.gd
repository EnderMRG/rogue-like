extends Node2D

var weapon_damage: float = 1.0
@export var speed: float = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	look_at(get_global_mouse_position())
	$Sprite2D/AnimationPlayer.play("slashframe")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position += transform.x * speed * delta


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "slashframe":
		queue_free()


func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.name != "hitbox":
		return
	var target = area.get_parent()
	if target.is_in_group("enemy") and target.has_method("take_damage"):
		target.take_damage(weapon_damage)
