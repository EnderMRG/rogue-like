extends Node2D
@export var speed = 100

@onready var animated_sprite = $AnimatedSprite2D
var can_slash: bool = true
@export var slash_time: float = 0.3
@export var sword_return_time: float = 0.5
@export var weapon_damage: float = 1.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var input_direction = Input.get_vector("Left", "Right", "Up", "Down")
	if input_direction:
		position += input_direction*speed*delta
		animated_sprite.play("run")
		if input_direction.x != 0 and can_slash:
			animated_sprite.flip_h = false
			var facing_dir = -1 if input_direction.x < 0 else 1
			animated_sprite.scale.x = facing_dir * abs(animated_sprite.scale.x)
	else:
		animated_sprite.play("idle")
	if Input.is_action_pressed("attack") and can_slash:
		var mouse_x = get_global_mouse_position().x
		var facing_dir = -1 if mouse_x < global_position.x else 1
		animated_sprite.scale.x = facing_dir * abs(animated_sprite.scale.x)
		
		$AnimatedSprite2D/weapon/AnimationPlayer.speed_scale = $AnimatedSprite2D/weapon/AnimationPlayer.get_animation("slash").length/slash_time
		$AnimatedSprite2D/weapon/AnimationPlayer.play("slash")
		can_slash = false

const sword_slash_preload = preload("res://sword_slash.tscn")
func spawn_slash():
	var sword_slash_var = sword_slash_preload.instantiate()
	sword_slash_var.global_position = global_position
	var anim_player = sword_slash_var.get_node("Sprite2D/AnimationPlayer")
	anim_player.speed_scale = anim_player.get_animation("slashframe").length/slash_time
	sword_slash_var.weapon_damage = weapon_damage
	get_parent().add_child(sword_slash_var)


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "slash":
		$AnimatedSprite2D/weapon/AnimationPlayer.speed_scale = $AnimatedSprite2D/weapon/AnimationPlayer.get_animation("slash_rev").length/slash_time
		$AnimatedSprite2D/weapon/AnimationPlayer.play("slash_rev")
	else:
		can_slash = true
