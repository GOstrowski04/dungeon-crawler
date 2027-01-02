extends CharacterBody3D
class_name Player

const SPEED = 4.0
@export var mouse_sensitivity := 0.0015
@export var health_potion: ConsumableData

@onready var camera: Camera3D = $Camera3D
@onready var camera_ray: RayCast3D = $Camera3D/RayCast3D
@onready var hud: CanvasLayer = $HUD
@onready var inventory: Inventory = $Inventory
@onready var health: Health = $Health
@onready var mana: Mana = $Mana
@onready var stats: Stats = $Stats
@onready var melee_attack: MeleeAttack = $MeleeAttack
@onready var equipment: Equipment = $Equipment
func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	TranslationServer.set_locale("pl")
	for i in get_tree().get_nodes_in_group("enemies"):
		i.died.connect(stats.add_player_exp)
func _unhandled_input(event: InputEvent) -> void:
	# Handles camera movement with mouse.
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		rotate_y(-event.screen_relative.x * mouse_sensitivity)
		camera.rotation.x = clamp(camera.rotation.x - event.screen_relative.y * mouse_sensitivity, -1.2, 1.2)
	
	# Handles interaction.
	if event.is_action_pressed("interact"):
		if camera_ray.is_colliding():
			var target := camera_ray.get_collider()
			if target.has_method("interact"):
				target.interact(self)
	if event.is_action_pressed("use_item"):
		inventory.use_item(health_potion)
	if event.is_action_pressed("attack"):
		melee_attack.try_attack()
func _physics_process(delta: float) -> void:
	# Handles gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	# Handles horizontal movement.
	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()

func show_message(text: String) -> void:
	hud.show_message(text)

func take_damage(damage: int, damage_type: DamageTypes.Type):
	var res = minf(equipment.get_resistances()[damage_type], 1.0)
	health.reduce_health(roundi(damage * (1-res)))
