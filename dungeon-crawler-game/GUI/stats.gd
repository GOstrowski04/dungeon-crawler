extends VBoxContainer

@onready var level_bar: ProgressBar = $Level/LevelBar
@onready var level_label: Label = $Level/LevelLabel
@onready var health_bar: ProgressBar = $HPMP/Health/HealthBar
@onready var health_label: Label = $HPMP/Health/HealthBar/HealthLabel
@onready var mana_bar: ProgressBar = $HPMP/Mana/ManaBar
@onready var mana_label: Label = $HPMP/Mana/ManaBar/ManaLabel
@onready var patk_bar: ProgressBar = $BattleStats/Physical/PATK/PATKBar
@onready var patk_label: Label = $BattleStats/Physical/PATK/PATKBar/PATKLabel
@onready var pdef_bar: ProgressBar = $BattleStats/Physical/PDEF/PDEFBar
@onready var pdef_label: Label = $BattleStats/Physical/PDEF/PDEFBar/PDEFLabel
@onready var matk_bar: ProgressBar = $BattleStats/Magical/MATK/MATKBar
@onready var matk_label: Label = $BattleStats/Magical/MATK/MATKBar/MATKLabel
@onready var mdef_bar: ProgressBar = $BattleStats/Magical/MDEF/MDEFBar
@onready var mdef_label: Label = $BattleStats/Magical/MDEF/MDEFBar/MDEFLabel
@onready var slash_label: Label = $ResistanceStats/HBoxContainer/VBoxContainer/Slash
@onready var impact_label: Label = $ResistanceStats/HBoxContainer/VBoxContainer/Impact
@onready var magic_label: Label = $ResistanceStats/HBoxContainer/VBoxContainer2/Magic
@onready var fire_label: Label = $ResistanceStats/HBoxContainer/VBoxContainer2/Fire

@export var health: Health
@export var mana: Mana
@export var stats: Stats
@export var equipment: Equipment

var resistances: Dictionary[DamageTypes.Type, Label]
func _ready() -> void:
	resistances = {
		DamageTypes.Type.SLASH: slash_label,
		DamageTypes.Type.IMPACT: impact_label,
		DamageTypes.Type.MAGIC: magic_label,
		DamageTypes.Type.FIRE: fire_label,
	}
	self._update_health_bar(health.current_health, health.max_health)
	self._update_mana_bar(mana.current_mana, mana.max_mana)
	self._update_stat_bar(Stats.Type.PHYS_ATK, stats.stat_data[Stats.Type.PHYS_ATK])
	self._update_stat_bar(Stats.Type.PHYS_DEF, stats.stat_data[Stats.Type.PHYS_DEF])
	self._update_stat_bar(Stats.Type.MAG_ATK, stats.stat_data[Stats.Type.MAG_ATK])
	self._update_stat_bar(Stats.Type.MAG_DEF, stats.stat_data[Stats.Type.MAG_DEF])
	self._update_level_bar(stats.player_exp, stats.get_next_player_exp())
	self._update_level_label(stats.player_level)
	self._update_resistances()

func _update_resistances():
	var temp: Dictionary[DamageTypes.Type, float] = equipment.get_resistances()
	for i in temp:
		var label = resistances[i]
		label.text = "%s: %.1f%%" % [tr("UI_DAMAGE_TYPE_" + DamageTypes.Type.find_key(i)), temp[i]*100]
		
func _update_health_bar(current_health: int, max_health: int):
	health_bar.max_value = max_health
	health_bar.value = current_health
	health_label.text = str(current_health) + " / " + str(max_health)

func _update_mana_bar(current_mana: int, max_mana: int):
	mana_bar.max_value = max_mana
	mana_bar.value = current_mana
	mana_label.text = str(current_mana) + " / " + str(max_mana)

func _update_stat_bar(stat_type: Stats.Type, stat: Stats.Stat):
	match stat_type:
		Stats.Type.PHYS_ATK:
			patk_bar.max_value = stat.get_next_exp()
			patk_bar.value = stat.exp_points
			patk_label.text = str(stat.level)
		Stats.Type.PHYS_DEF:
			pdef_bar.max_value = stat.get_next_exp()
			pdef_bar.value = stat.exp_points
			pdef_label.text = str(stat.level)
		Stats.Type.MAG_ATK:
			matk_bar.max_value = stat.get_next_exp()
			matk_bar.value = stat.exp_points
			matk_label.text = str(stat.level)
		Stats.Type.MAG_DEF:
			mdef_bar.max_value = stat.get_next_exp()
			mdef_bar.value = stat.exp_points
			mdef_label.text = str(stat.level)

func _update_level_bar(current_exp: int, next_exp: int):
	level_bar.max_value = next_exp
	level_bar.value = current_exp

func _update_level_label(current_level: int):
	level_label.text = tr("UI_LEVEL") + " " + str(current_level)
