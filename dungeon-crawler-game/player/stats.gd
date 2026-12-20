extends Node
class_name Stats

enum Type {PHYS_ATK, PHYS_DEF, MAG_ATK, MAG_DEF}
var player_level: int
var player_exp: int
var stat_data: Dictionary[Type, Stat] = {}

@export var health: Health
@export var mana: Mana

signal stat_exp_changed(stat_type: Type, stat_exp: int)
signal stat_level_changed(stat_type: Type, stat_level: int)
signal player_exp_changed(player_exp: int, next_level_exp: int)
signal player_level_changed(player_level: int)

class Stat:
	var level: int
	var exp_points: int
	
	func _init() -> void:
		level = 1
		exp_points = 0

	func gain_exp(value: int) -> bool:
		var levels_gained: bool = false
		if value > 0:
			self.exp_points += value
			while exp_points >= self.get_next_exp():
				self.exp_points -= self.get_next_exp()
				self.level += 1
				levels_gained = true
		else:
			push_warning("Exp value must be above 0")
		return levels_gained

	func get_next_exp() -> int:
		return floori(100 * (pow(1.25, self.level-1)))

func _ready() -> void:
	for i: Type in Type.values():
		stat_data[i] = Stat.new()
	self.player_level = 1
	self.player_exp = 0

func add_stat_exp(stat_type: Type, value: int) -> void:
	if not stat_type in stat_data:
		push_error("Stat type error.")
		return
	elif value <= 0:
		push_warning("Exp value must be above 0")
		return
	if stat_data[stat_type].gain_exp(value):
		stat_level_changed.emit(stat_type, stat_data[stat_type].level)
	stat_exp_changed.emit(stat_type, stat_data[stat_type].exp_points)

func add_player_exp(value: int) -> void:
	if value <= 0:
		push_warning("Exp value must be above 0")
		return
	var levels_gained: bool = false
	self.player_exp += value
	while player_exp >= self.get_next_player_exp():
				self.player_exp -= self.get_next_player_exp()
				health.increase_max(floori(2*pow(1.75, self.player_level-1)))
				mana.increase_max(floori(2*pow(1.3, self.player_level-1)))
				self.player_level += 1
				levels_gained = true
	if levels_gained:
		player_level_changed.emit(self.player_level)
	player_exp_changed.emit(self.player_exp, self.get_next_player_exp())

func get_next_player_exp() -> int:
		return floori(10 * (pow(1.6, self.player_level-1)))
