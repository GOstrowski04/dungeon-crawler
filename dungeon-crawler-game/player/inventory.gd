extends Node
class_name Inventory
signal inventory_changed(item: ItemData)

var unlocked_items: Array[ItemData] = []
var consumables: Dictionary[ItemData, int] = {}
@export var health: Health
@export var mana: Mana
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
		inventory_changed.emit(item)
	elif not has_item(item):
		unlocked_items.append(item)
		inventory_changed.emit(item)
	else:
		push_warning("Player already owns this item.")

func use_item(item: ConsumableData) -> void:
	if not has_item(item) or (item.health_restored > 0 and health.current_health == health.max_health) or (item.mana_restored > 0 and mana.current_mana == mana.max_mana):
		print("Can't use the item")
		return
	else:
		var item_data: ItemData = item
		health.heal(item.health_restored)
		mana.restore(item.mana_restored)
		consumables[item_data] -= 1
		inventory_changed.emit(item)

func get_items(item_type: ItemData.Type) -> Array[ItemData]:
	var items: Array[ItemData] = []
	if item_type == ItemData.Type.CONSUMABLE:
		for item in consumables:
			items.append(item)
	else:
		for item in unlocked_items:
			if item.type == item_type:
				items.append(item)
	return items
