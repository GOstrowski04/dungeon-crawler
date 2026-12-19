extends Control

@onready var health_bar: ProgressBar = $HealthBar
@onready var health_label: Label = $HealthBar/HealthLabel
@onready var mana_bar: ColorRect = $ManaBar/ColorRect
@onready var mana_label: Label = $ManaBar/ManaLabel
@onready var level_bar: TextureProgressBar = $Circle/LevelCircle
@onready var level_label: Label = $Circle/LevelCircle/LevelLabel

@export var health: Health
@export var mana: Mana
@export var stats: Stats

var health_bar_tween: Tween
var mana_bar_tween: Tween
var level_bar_tween: Tween

func _ready() -> void:
	self._update_health_bar(health.current_health, health.max_health)
	self._set_fill(float(mana.current_mana) / mana.max_mana)
	self._update_mana_label(mana.current_mana, mana.max_mana)
	self._update_level_bar(stats.player_exp, stats.get_next_player_exp())
	self._update_level_label(stats.player_level)

func _update_health_bar(current_health: int, max_health: int):
	if health_bar_tween and health_bar_tween.is_valid():
		health_bar_tween.kill()
	health_bar_tween = create_tween()
	health_bar.max_value = max_health
	health_bar_tween.tween_property(health_bar, "value", current_health, 0.7)
	health_label.text = str(current_health) + " / " + str(max_health)

func _update_mana_bar(current_mana: int, max_mana: int):
	if mana_bar_tween and mana_bar_tween.is_valid():
		mana_bar_tween.kill()
	mana_bar_tween = create_tween()
	mana_bar_tween.tween_method(_set_fill, mana_bar.material.get_shader_parameter("fill"), float(current_mana) / max_mana, 1)
	_update_mana_label(current_mana, max_mana)

func _update_mana_label(current_mana: int, max_mana: int):
	mana_label.text = str(current_mana) + "\n⎯\n" + str(max_mana)

func _set_fill(value: float):
	mana_bar.material.set_shader_parameter("fill", value)

func _update_level_bar(current_exp: int, next_exp: int):
	level_bar.max_value = next_exp
	if level_bar_tween and level_bar_tween.is_valid():
		level_bar_tween.kill()
	level_bar_tween = create_tween()
	level_bar.max_value = next_exp
	level_bar_tween.tween_property(level_bar, "value", current_exp, 0.5)

func _update_level_label(current_level: int):
	level_label.text = str(current_level)
	
