extends ItemData
class_name WeaponData

@export var damage: int
@export var attack_speed: float
@export var reach: float
@export var damage_type: DamageTypes.Type
func _init() -> void:
	self.type = ItemData.Type.WEAPON
