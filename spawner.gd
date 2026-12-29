extends Node2D

@export var zombai_scene:  PackedScene
@export var min_interval = 0.6
@export var max_zombai = 25

func _on_timer_timeout() -> void:
	if get_tree().get_nodes_in_group("zombai").size() >= max_zombai:
		return
	
	var points = $Points.get_children()
	var z = zombai_scene.instantiate()
	get_parent().add_child(z)
	z.global_position = points.pick_random().global_position
	$Timer.wait_time = max(min_interval, $Timer.wait_time * 0.95)
