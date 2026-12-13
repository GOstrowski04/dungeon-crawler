extends StaticBody3D

func interact(player: Node) -> void:
	player.has_key = true
	player.show_message("MSG_KEY_PICKED_UP")
	queue_free()
