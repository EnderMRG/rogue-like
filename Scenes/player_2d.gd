extends Node2D
@export var speed = 120

@onready var animated_sprite = $AnimatedSprite2D
var can_slash: bool = true
@export var slash_time: float = 0.3
@export var sword_return_time: float = 0.5
@export var weapon_damage: float = 1.0

var hearts_list: Array[Node] = []
var health = 4

var is_hurt: bool = false
@export var knockback_distance: float = 12.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var hearts_parents = $HealthBar/HBoxContainer
	for child in hearts_parents.get_children():
		hearts_list.append(child)
	update_heart_display()


const game_over_preload = preload("res://Scenes/game_over.tscn")

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_P and health > 0:
			take_damage(1)



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if health <= 0:
		return
		
	var input_direction = Input.get_vector("Left", "Right", "Up", "Down")
	if input_direction:
		position += input_direction*speed*delta
		if not is_hurt:
			animated_sprite.play("run")
		if input_direction.x != 0 and can_slash:
			animated_sprite.flip_h = false
			var facing_dir = -1 if input_direction.x < 0 else 1
			animated_sprite.scale.x = facing_dir * abs(animated_sprite.scale.x)
	else:
		if not is_hurt:
			animated_sprite.play("idle")
	if Input.is_action_pressed("attack") and can_slash:
		var mouse_x = get_global_mouse_position().x
		var facing_dir = -1 if mouse_x < global_position.x else 1
		animated_sprite.scale.x = facing_dir * abs(animated_sprite.scale.x)
		
		$AnimatedSprite2D/weapon/AnimationPlayer.speed_scale = $AnimatedSprite2D/weapon/AnimationPlayer.get_animation("slash").length/slash_time
		$AnimatedSprite2D/weapon/AnimationPlayer.play("slash")
		can_slash = false

const sword_slash_preload = preload("res://Scenes/sword_slash.tscn")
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
		
func take_damage(amount: int = 1, damage_source_pos: Vector2 = Vector2.ZERO) -> void:
	if health <= 0:
		return
		
	health = max(0, health - amount)
	update_heart_display()
	
	is_hurt = true
	animated_sprite.play("hit")
	
	# 1. Knockback: Bump player backward away from damage source or facing direction
	var knock_dir = (global_position - damage_source_pos).normalized() if damage_source_pos != Vector2.ZERO else -Vector2(sign(animated_sprite.scale.x), 0)
	if knock_dir == Vector2.ZERO:
		knock_dir = Vector2.LEFT
	var knock_tween = create_tween()
	knock_tween.tween_property(self, "position", position + knock_dir * knockback_distance, 0.12).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	
	# 2. Red Flash effect (0.2s)
	animated_sprite.modulate = Color(2.0, 0.3, 0.3, 1.0)
	var flash_tween = create_tween()
	flash_tween.tween_property(animated_sprite, "modulate", Color.WHITE, 0.2)
	
	# 3. Check for Game Over when health is depleted
	if health <= 0:
		can_slash = false
		await get_tree().create_timer(0.4).timeout
		show_game_over()
		return
	
	# Hold hit animation frame for 0.2s then release movement animation
	await get_tree().create_timer(0.2).timeout
	is_hurt = false


func show_game_over() -> void:
	var game_over_scene = game_over_preload.instantiate()
	get_tree().current_scene.add_child(game_over_scene)



func update_heart_display() -> void:
	for i in range(hearts_list.size()):
		var heart_sprite: AnimatedSprite2D = hearts_list[i].get_node_or_null("AnimatedSprite2D")
		if not heart_sprite:
			continue
		
		if i < health:
			heart_sprite.play("Idle")
		elif i == health:
			heart_sprite.play("Dmg")
		else:
			heart_sprite.play("Empty")
