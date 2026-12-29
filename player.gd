extends CharacterBody2D


@export var speed = 250.0
@export var bullet_scene : PackedScene
@export var fire_rate = 0.15
var cooldown = 0.0


func _physics_process(delta):
	var dir = Input.get_vector("move_left", "move_right", "move_up","move_down")
	velocity = dir * speed
	move_and_slide()
	look_at(get_global_mouse_position())
	position = position.clamp(Vector2(20, 20), Vector2(1920, 1068))
	cooldown -= delta
	if Input.is_action_pressed("shoot") and cooldown <= 0:
		shoot()
		cooldown = fire_rate


func shoot():
	var b = bullet_scene.instantiate()
	get_parent().add_child(b)
	b.global_transform = $Muzzel.global_transform

	


func _on_health_died() -> void:
	set_physics_process(false)
	hide()


func _on_health_damaged() -> void:
	$Sprite2D.modulate = Color.RED
	create_tween().tween_property($Sprite2D, "modulate", Color.WHITE, 0.2)
	print("Player health: ", $Health.health)
	$DamageSound.play()
