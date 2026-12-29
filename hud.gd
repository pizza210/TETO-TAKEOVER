extends CanvasLayer

var score = 0
var player_health
func _ready():
	add_to_group("hud")
	player_health = get_tree().get_first_node_in_group("player").get_node("Health")
	$HealthBar.max_value = player_health.max_health
	player_health.damaged.connect(update_health)
	player_health.healed.connect(update_health)
	update_health()
	
	
func update_health():
	$HealthBar.value = player_health.health
	
func add_score(points):
	score += points
	$ScoreLabel.text = "Score: " + str(score)
