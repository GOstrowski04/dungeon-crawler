extends StaticBody3D
signal pulled

var _is_pulled := false
func interact(_player: Node) -> void:
	if not _is_pulled:
		var tween = create_tween()
		# remember to change self to a pivot point once I'm done with making a model for it in blender.
		tween.tween_property(self, "rotation", Vector3(deg_to_rad(90),0,0), 0.75).as_relative()
		tween.tween_callback(pulled.emit)
		_is_pulled = true
