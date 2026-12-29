extends CanvasLayer


const SAVE_PATH = "user://highscore.save"

func _ready():
	hide()
	var player_health = get_tree().get_first_node_in_group("player").get_node("Health")
	player_health.died.connect(show_game_over)
	
	
func show_game_over():
	var score = get_tree().get_first_node_in_group("hud").score
	var best = load_best()
	if score > best:
		best = score
		save_best(best)
	$Box/ScoreLabel.text = "Score: " + str(score)
	$Box/BestLabel2.text = "Best: " + str(best)
	show()
	get_tree().paused = true
		

func load_best():
	if not FileAccess.file_exists(SAVE_PATH):
		return 0
	var file = FileAccess.open(SAVE_PATH, FileAccess.READ)
	return file.get_32()
	
func save_best(value):
	var file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	file.store_32(value)
	


func _on_restart_button_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()
