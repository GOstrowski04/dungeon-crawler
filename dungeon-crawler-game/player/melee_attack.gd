extends Node
class_name MeleeAttack
@onready var attack_cooldown: Timer = $AttackCooldown
@export var camera_shape: ShapeCast3D
@export var equipment: Equipment

func try_attack() -> void:
	var weapon = equipment.get_weapon()
	if weapon and attack_cooldown.is_stopped():
		attack_cooldown.start(1.0 / weapon.attack_speed)
		print(weapon.name)
		camera_shape.force_shapecast_update()
		if camera_shape.is_colliding():
			for i in camera_shape.get_collision_count():
				var target = camera_shape.get_collider(i)
				if target.has_method("take_damage") and target is not Player:
					target.take_damage(weapon.damage, weapon.damage_type)
