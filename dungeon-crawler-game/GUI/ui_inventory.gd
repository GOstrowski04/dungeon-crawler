extends HBoxContainer

@onready var item_categories: TabBar = $ItemList/ItemCategories
@onready var items: VBoxContainer = $ItemList/ScrollContainer/Items
@onready var item_name: Label = $ItemInfo/ItemName
@onready var item_description: RichTextLabel = $ItemInfo/ItemDescription
@export var inventory: Inventory
var btn_group := ButtonGroup.new()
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
	for item in items_shown:
		var item_button: Button = Button.new()
		if not first_btn:
			first_btn = item_button
		item_button.toggle_mode = true
		item_button.button_group = btn_group
		item_button.text = tr(item.name)
		if item.type == ItemData.Type.CONSUMABLE:
			item_button.text += ": " + str(inventory.consumables[item])
		item_button.alignment =HORIZONTAL_ALIGNMENT_LEFT
		item_button.pressed.connect(_on_item_selected.bind(item))
		items.add_child(item_button)
	if not items_shown.is_empty():
		first_btn.button_pressed = true
		_on_item_selected(items_shown[0])

func _on_item_selected(item: ItemData) -> void:
	item_name.text = tr(item.name)
	item_description.text = item.show_stats()
