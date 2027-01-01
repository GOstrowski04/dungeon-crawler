extends ItemData
class_name ArmorData
@export var defense: int
@export var resistances: Dictionary[DamageTypes.Type, float] = {}
@export var slot: ItemData.Slot
func _init() -> void:
	self.type = ItemData.Type.ARMOR
	for i in DamageTypes.Type.values():
		resistances[i] = 0.0

func show_stats() -> String:
	var lines: PackedStringArray = [
		"[color=#ff5555]%s: %d[/color]" % [tr("UI_ARMOR_DEFENSE"),defense],
		"[color=#ffd166]%s: %s[/color]" % [tr("UI_ARMOR_TYPE"),tr("UI_ARMOR_TYPE_"+ItemData.Slot.keys()[slot])],
	]
	for i in DamageTypes.Type:
		lines.append("%s: %.1f%%" % [tr("UI_DAMAGE_TYPE_" + DamageTypes.Type.find_key(i)), get_resistance(i)*100])
	lines.append(tr(self.description))
	return "\n".join(lines)

func get_resistance(res_type: DamageTypes.Type) -> float:
	return resistances.get(res_type, resistances.get(res_type, 0.0))
