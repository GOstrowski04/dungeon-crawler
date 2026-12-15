extends Node
class_name Inventory
signal item_added(item: ItemData)
var unlocked_items: Array[ItemData] = []
var consumables: Dictionary[ItemData, int] = {}

func has_item(item: ItemData) -> bool:
	if item.type == ItemData.Type.CONSUMABLE:
		return consumables.get(item,0) > 0
	return item in unlocked_items

func add_item(item: ItemData) -> void:
	if item == null:
		push_error("No item assigned to a pickup.")
		return
	if item.type == ItemData.Type.CONSUMABLE:
		consumables[item] = consumables.get(item, 0) + 1
		item_added.emit(item)
	elif not has_item(item):
		unlocked_items.append(item)
		item_added.emit(item)
	else:
		push_warning("Player already owns this item.")
