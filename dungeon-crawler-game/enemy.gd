extends CharacterBody3D
class_name Enemy

const SPEED = 3.0
@export var resistances: Dictionary[DamageTypes.Type, float]

@onready var health: Health = $Health
@onready var mesh: MeshInstance3D = $MeshInstance3D
@onready var collision: CollisionShape3D = $CollisionShape3D
var death_tween: Tween

func _ready() -> void:
	health.died.connect(die)

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	move_and_slide()

func take_damage(damage: int, damage_type: DamageTypes.Type):
	var res = minf(resistances.get(damage_type, 0.0), 1.0)
	health.reduce_health(roundi(damage * (1-res)))

func die():
	var mesh_material = mesh.get_active_material(0)
	collision.set_deferred("disabled", true)
	self.set_physics_process(false)
	death_tween = create_tween()
	death_tween.tween_property(mesh_material, "albedo_color", Color(Color.RED, 0.0), 1.0)
	death_tween.tween_callback(queue_free)
