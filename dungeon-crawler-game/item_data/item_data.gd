extends Resource
class_name ItemData

enum Type {WEAPON, ARMOR, KEY, CONSUMABLE}
enum Slot {WEAPON, HELMET, CHESTPLATE, LEGGINGS, NONE}

@export var id: String
@export var name: String
@export var description: String
@export var type: Type
@export var model: PackedScene

func show_stats() -> String:
	return tr(description)

func get_slot() -> Slot:
	return Slot.NONE
