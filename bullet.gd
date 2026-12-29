extends Area2D

@export var speed = 900.0


func _ready():
	body_entered.connect(_on_body_entered)
	
	
func _physics_process(delta):
	position += transform.x * speed * delta
	


func _on_body_entered(body):
	if body.has_node("Health"):
		body.get_node("Health").take_damage(2)
	if body.is_in_group("player"):
		return
		
	queue_free()
	
	
	
func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
	
