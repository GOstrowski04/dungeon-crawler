extends CanvasLayer

@export var inventory: Inventory
@export var inventory_ui: HBoxContainer
func _ready() -> void:
	self.hide()

func open() -> void:
	if not self.visible and not get_tree().paused:
		get_tree().paused = true
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		inventory_ui.refresh()
		self.show()

func close() -> void:
	if self.visible:
		get_tree().paused = false
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		self.hide()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_tab_menu"):
		if self.visible:
			self.close()
		else:
			self.open()
		get_viewport().set_input_as_handled()
	if event.is_action_pressed("ui_cancel") and self.visible:
		self.close()
		get_viewport().set_input_as_handled()
