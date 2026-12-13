extends StaticBody3D

var _is_open := false

func interact() -> void:
	if not _is_open:
		get_tree().create_tween().tween_property(self, "rotation", Vector3(0, deg_to_rad(90),0), 0.75).as_relative()
		_is_open = true
