extends HBoxContainer

@onready var item_categories: TabBar = $ItemList/ItemCategories
@onready var items: VBoxContainer = $ItemList/ScrollContainer/Items
@onready var item_name: Label = $ItemInfo/ItemName
@onready var item_description: RichTextLabel = $ItemInfo/VBoxContainer/ItemDescription
@onready var use_button: Button = $ItemInfo/VBoxContainer/UseButton
@export var inventory: Inventory
@export var equipment: Equipment

var btn_group := ButtonGroup.new()
var selected_item: ItemData
var selected_btn: Button
var item_cats: Array[ItemData.Type] = [ItemData.Type.WEAPON, ItemData.Type.ARMOR, ItemData.Type.CONSUMABLE, ItemData.Type.KEY]
func _ready() -> void:
	refresh()

func _on_tab_changed(_value: int) -> void:
	refresh()

func refresh():
	for child in items.get_children():
		child.queue_free()
	var items_shown = inventory.get_items(item_cats[item_categories.current_tab])
	var first_btn: Button = null
	var selected_button: Button = null
	for item in items_shown:
		var item_button: Button = Button.new()
		if item == selected_item:
			selected_button = item_button
		if not first_btn:
			first_btn = item_button
		item_button.toggle_mode = true
		item_button.button_group = btn_group
		item_button.text = tr(item.name)
		if item.type == ItemData.Type.CONSUMABLE:
			item_button.text += ": " + str(inventory.consumables[item])
		if equipment.is_equipped(item):
			item_button.text += " " + tr("UI_ITEM_EQUIPPED")
		item_button.alignment =HORIZONTAL_ALIGNMENT_LEFT
		item_button.pressed.connect(_on_item_selected.bind(item))
		items.add_child(item_button)
	if selected_item == null:
		if not items_shown.is_empty():
			first_btn.button_pressed = true
			_on_item_selected(items_shown[0])
	else:
		if selected_button != null:
			selected_button.button_pressed = true
		_on_item_selected(selected_item)

func _on_item_selected(item: ItemData) -> void:
	selected_item = item
	item_name.text = tr(item.name)
	item_description.text = item.show_stats()
	if item.type == ItemData.Type.CONSUMABLE:
		if inventory.consumables[item] <= 0:
			use_button.disabled = true
		else:
			use_button.disabled = false
		use_button.text = tr("UI_USE_BUTTON")
		use_button.visible = true
	elif item.get_slot() != ItemData.Slot.NONE:
		if equipment.is_equipped(item):
			use_button.text = tr("UI_UNEQUIP_BUTTON")
		else:
			use_button.text = tr("UI_EQUIP_BUTTON")
		use_button.visible = true
		use_button.disabled = false
	else:
		use_button.visible = false

func _use_selected_item() -> void:
	if selected_item == null:
		return
	if selected_item.type == ItemData.Type.CONSUMABLE:
		inventory.use_item(selected_item as ConsumableData)
	elif selected_item.get_slot() != ItemData.Slot.NONE:
		if equipment.is_equipped(selected_item):
			equipment.unequip(selected_item)
		else:
			equipment.equip(selected_item)
