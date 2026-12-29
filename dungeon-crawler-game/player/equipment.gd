extends Node
class_name Equipment

var equipped_items: Dictionary[ItemData.Slot, ItemData] = {}
@export var inventory: Inventory
signal equipment_changed

func _ready() -> void:
	for i in ItemData.Slot.values():
		if i != ItemData.Slot.NONE:
			equipped_items[i] = null

func is_equipped(item: ItemData) -> bool:
	if item.get_slot() == ItemData.Slot.NONE:
		return false
	return equipped_items[item.get_slot()] == item

func equip(item: ItemData) -> void:
	if item.get_slot() == ItemData.Slot.NONE:
		return
	if inventory.has_item(item):
		equipped_items[item.get_slot()] = item
		equipment_changed.emit()
	else:
		push_warning("Player doesn't own this item.")

func unequip(item: ItemData) -> void:
	if item.get_slot() == ItemData.Slot.NONE:
		return
	if is_equipped(item):
		equipped_items[item.get_slot()] = null
		equipment_changed.emit()

func get_weapon() -> WeaponData:
	return equipped_items[ItemData.Slot.WEAPON] as WeaponData

func get_resistances() -> Dictionary[DamageTypes.Type, float]:
	var temp: Dictionary[DamageTypes.Type, float] = {}
	for type in DamageTypes.Type.values():
		temp[type] = 0.0
	for item in equipped_items.values():
		if item is ArmorData:
			for res in DamageTypes.Type.values():
				temp[res] += item.get_resistance(res)
	return temp
