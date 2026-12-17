extends Node
class_name Mana
signal mana_changed(current_mana: int, max_mana: int)

@export var max_mana: int = 5
var current_mana: int

func _ready() -> void:
	current_mana = max_mana
	
func use_mana(amount: int) -> void:
	if current_mana >= amount:
		current_mana = maxi(0, current_mana-amount)
		mana_changed.emit(current_mana, max_mana)

func restore(amount: int) -> void:
	current_mana= mini(max_mana, current_mana+amount)
	mana_changed.emit(current_mana, max_mana)

func increase_max(amount: int) -> void:
	max_mana += amount
	restore(amount)
