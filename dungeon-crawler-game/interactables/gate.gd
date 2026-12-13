extends StaticBody3D

var _is_open := false


func open() -> void:
	if not _is_open:
		create_tween().tween_property(self, "position", Vector3(0, -2.41,0), 2).as_relative()
		_is_open = true
