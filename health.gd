extends Node2D

signal died
signal damaged
signal healed

@export var max_health = 3
var health = 0

func _ready():
	health = max_health
	
func take_damage(amount):
	if health <= 0:
		return
	health -= amount
	damaged.emit()
	if health <= 0:
		died.emit()

func heal(amount):
	health = min(health + amount, max_health)
	healed.emit()
