extends Node
class_name Health
signal health_changed(current_health: int, max_health: int)
signal died

@export var max_health: int = 10
var current_health: int

func _ready() -> void:
	current_health = max_health

func reduce_health(amount: int) -> void:
	if current_health > 0:
		current_health = maxi(0, current_health-amount)
		health_changed.emit(current_health, max_health)
		if current_health <= 0:
			died.emit()

func heal(amount: int) -> void:
	if current_health > 0:
		current_health = mini(max_health, current_health+amount)
		health_changed.emit(current_health, max_health)

func increase_max(amount: int) -> void:
	max_health += amount
	heal(amount)
