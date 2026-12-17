extends ItemData
class_name ConsumableData

@export var health_restored: int
@export var mana_restored: int

func _init() -> void:
	self.type =  ItemData.Type.CONSUMABLE
