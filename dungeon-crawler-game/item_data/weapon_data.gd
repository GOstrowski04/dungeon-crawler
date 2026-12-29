extends ItemData
class_name WeaponData

@export var damage: int
@export var attack_speed: float
@export var reach: float
@export var damage_type: DamageTypes.Type
func _init() -> void:
	self.type = ItemData.Type.WEAPON
func show_stats() -> String:
	var lines: PackedStringArray = [
		"[color=#ff5555]%s: %d[/color]" % [tr("UI_WEAPON_DMG"),damage],
		"[color=#ffd166]%s: %.2f[/color]" % [tr("UI_WEAPON_SPEED"),attack_speed],
		"[color=#66d9e8]%s: %.1f[/color]" % [tr("UI_WEAPON_REACH"),reach],
		"[color=#d0bfff]%s: %s[/color]" % [tr("UI_WEAPON_TYPE"),DamageTypes.Type.keys()[damage_type]],
		tr(self.description)
	]
	return "\n".join(lines)

func get_slot() -> Slot:
	return ItemData.Slot.WEAPON
