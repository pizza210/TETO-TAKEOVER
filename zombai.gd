extends CharacterBody2D

@export var speed = 120.0
@export var damage = 1
@export var attack_rate = 1.0
@export var attack_cooldown = 0.0
@export var pack_scene: PackedScene
@export var drop_chance = 0.25

var player

func _ready():
	player = get_tree().get_first_node_in_group("player")
	
	
func _physics_process(delta):
	velocity = global_position.direction_to(player.global_position) * speed
	move_and_slide()
	look_at(player.global_position)
	attack_cooldown -= delta
	var dist = global_position.distance_to(player.global_position)
	if dist < 40 and attack_cooldown <= 0:
		player.get_node("Health").take_damage(damage)
		attack_cooldown = attack_rate


func _on_health_died() -> void:
	get_tree().call_group("hud", "add_score", 1)
	if randf() < drop_chance:
		var pack = pack_scene.instantiate()
		pack.global_position = global_position
		get_parent().add_child.call_deferred(pack)
	set_physics_process(false)
	$CollisionShape2D.set_deferred("disabled", true)
	
	var tween = create_tween()
	tween.tween_property(self, "modulate:a", 0.0, 0.5)
	tween.tween_callback(queue_free)


func _on_health_damaged() -> void:
	$Sprite2D.modulate = Color.RED
	create_tween().tween_property($Sprite2D, "modulate", Color.WHITE, 0.2)
