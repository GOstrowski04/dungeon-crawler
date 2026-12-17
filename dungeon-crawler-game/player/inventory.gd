extends Node
class_name Inventory
signal inventory_changed(item: ItemData)

var unlocked_items: Array[ItemData] = []
var consumables: Dictionary[ItemData, int] = {}
@export var health: Health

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
	if not has_item(item) or (item.health_restored > 0 and health.current_health == health.max_health):
		print("Can't use the item")
		return
	else:
		var item_data: ItemData = item
		health.heal(item.health_restored)
		# here mana restore
		consumables[item_data] -= 1
		inventory_changed.emit(item)
