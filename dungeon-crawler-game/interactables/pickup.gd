extends Area3D

@export var item_data: ItemData

func interact(player: Node) -> void:
	player.inventory.add_item(item_data)
	player.show_message(tr("MSG_PICKED_UP") % tr(item_data.name))
	queue_free()
