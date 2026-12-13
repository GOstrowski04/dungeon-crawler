extends CanvasLayer

@onready var top_message: Label = $MessageLabel
@onready var message_disappear_timer: Timer = $Timer

func _ready() -> void:
	top_message.hide()

func show_message(text: String) -> void:
	top_message.text = text
	top_message.show()
	message_disappear_timer.start()

func hide_message() -> void:
	top_message.hide()
