extends Node2D

@onready var lasers = $Lasers
@onready var player = $Player
@onready var asteroids = $Asteroids
@onready var hud = $UI/HUD
@onready var player_spawn_pos = $PlayerSpawnPos
@onready var game_over_screen = $UI/GameOverScreen
@onready var player_spawn_area = $PlayerSpawnPos/PlayerSpawnArea

var asteroid_scene = preload("res://asteroid.tscn")
var max_asteroid := 10

var score := 0:
	set(value):
		score = value
		hud.score = score

var lives: int:
	set(value):
		lives = value
		hud.init_lives(lives)

func _ready():
	$MUSIC.play()
	$DeploySound.play()
	var timer = Timer.new()
	timer.wait_time = 2.0
	timer.autostart = true
	timer.timeout.connect(spawn_random_asteroid)
	add_child(timer)
	
	game_over_screen.visible = false
	score = 0
	lives = 3
	player.connect("laser_shot", _on_player_laser_shot)
	player.connect("died", _on_player_died)
	for asteroid in asteroids.get_children():
		asteroid.connect("exploded", _on_asteroid_exploded)
	
func _process(delta):
	if Input.is_action_just_pressed("reset"):
		get_tree().reload_current_scene()
	
func _on_player_laser_shot(laser):
	$LaserSound.play()
	lasers.add_child(laser)

func _on_asteroid_exploded(pos, size, points):
	$TETOSOUND.play()
	score += points
	for i in range(2):
		match size:
			Asteroid.AsteroidSize.LARGE:
				spawn_asteroid(pos, Asteroid.AsteroidSize.MEDIUM)
			Asteroid.AsteroidSize.MEDIUM:
				spawn_asteroid(pos, Asteroid.AsteroidSize.SMALL)
			Asteroid.AsteroidSize.SMALL:
				pass


func spawn_asteroid(pos, size):
	var a = asteroid_scene. instantiate()
	a.global_position = pos
	a.size = size
	a.connect("exploded", _on_asteroid_exploded)
	asteroids.call_deferred("add_child", a)

func _on_player_died():
	$GameOverSound.play()
	lives -= 1
	print(lives)
	if lives <= 0:
		await get_tree().create_timer(1).timeout
		game_over_screen.visible = true
	else:
		await get_tree().create_timer(1).timeout
		player.respawn(player_spawn_pos.global_position)

func spawn_random_asteroid():
	if asteroids.get_child_count() >= max_asteroid:
		return
		
	var screen = get_viewport_rect().size
	var pos: Vector2
	
	match randi_range(0, 3):
		0: pos = Vector2(randf_range(0, screen.x), 0)
	
	var a = asteroid_scene.instantiate()
	a.global_position = pos
	a.size = Asteroid.AsteroidSize.LARGE
	a.exploded.connect(_on_asteroid_exploded)
	asteroids.add_child(a)
	
func _unhandled_input(event):
	if event.is_action_pressed("ui_cancel"):
		get_tree().quit()

func _on_timer_timeout() -> void:
	pass 
