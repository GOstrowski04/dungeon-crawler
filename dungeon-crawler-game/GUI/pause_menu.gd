extends CanvasLayer

@onready var focus_button: Button = $CenterContainer/PanelContainer/VBoxContainer/ContinueButton

func open() -> void:
	if not self.visible and not get_tree().paused:
		get_tree().paused = true
		focus_button.grab_focus()
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		self.show()

func close() -> void:
	if self.visible:
		get_tree().paused = false
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		self.hide()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		if self.visible:
			self.close()
		else:
			self.open()
		get_viewport().set_input_as_handled()

func _on_settings_button_pressed() -> void:
	print("Opened the settings menu.")

func _on_quit_button_pressed() -> void:
	get_tree().quit()
