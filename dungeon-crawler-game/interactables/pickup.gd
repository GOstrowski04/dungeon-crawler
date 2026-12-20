extends Area3D

@export var item_data: ItemData

func interact(player: Node) -> void:
	player.inventory.add_item(item_data)
	player.health.take_damage(2)
	player.mana.use_mana(3)
	player.stats.add_player_exp(4)
	player.show_message(tr("MSG_PICKED_UP") % tr(item_data.name))
	queue_free()
