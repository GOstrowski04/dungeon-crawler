extends Resource
class_name ItemData

enum Type {WEAPON, ARMOR, KEY, CONSUMABLE}

@export var id: String
@export var name: String
@export var description: String
@export var type: Type
@export var model: PackedScene

func show_stats() -> String:
	return tr(description)
