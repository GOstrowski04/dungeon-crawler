extends StaticBody3D

var _is_open := false
@export var required_key: ItemData

func interact(player: Node) -> void:
	if not _is_open:
		if not required_key or player.inventory.has_item(required_key):
			create_tween().tween_property(self, "rotation", Vector3(0, deg_to_rad(90),0), 0.75).as_relative()
			_is_open = true
		else:
			player.show_message("MSG_NEEDS_KEY")
