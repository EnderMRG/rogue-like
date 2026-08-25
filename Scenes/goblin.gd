extends Node2D

@export var speed: float = 40.0
var player_chase = false
var player = null 
@export var max_health: float = 5.0
@export var attack_damage: int = 1
@export var attack_cooldown: float = 0.7
var health: float = 5.0
var can_attack: bool = true
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	health = max_health
	add_to_group("enemy")
	$AnimatedSprite2D.play("idle")
	$HealthBar.max_value = max_health
	$HealthBar.value = health
	$HealthBar.visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (player_chase == true):
		var direction = (player.position - position).normalized()
		position += direction * speed * delta
		$AnimatedSprite2D.play("run")
		
		if(player.position.x - position.x) < 0:
			$AnimatedSprite2D.flip_h = true
		else:
			$AnimatedSprite2D.flip_h = false
	else:
		$AnimatedSprite2D.play("idle")
		
	if can_attack:
		for area in $hitbox.get_overlapping_areas():
			var body = area.get_parent()
			if body.has_method("take_damage") and not body.is_in_group("enemy"):
				body.take_damage(attack_damage, global_position)
				can_attack = false
				get_tree().create_timer(attack_cooldown).timeout.connect(func(): can_attack = true)
				break


func _on_detection_area_area_entered(area: Area2D) -> void:
	if area.get_parent() == self:
		return
	player = area.get_parent()
	player_chase = true

func _on_detection_area_area_exited(area: Area2D) -> void:
	if area.get_parent() == self:
		return
	player = null
	player_chase = false

func take_damage(amount: float) -> void:
	health -= amount
	$HealthBar.value = health
	$HealthBar.visible = true
	if health <= 0:
		queue_free()
