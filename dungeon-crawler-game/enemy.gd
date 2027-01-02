extends CharacterBody3D
class_name Enemy

const SPEED = 1.5
enum State {IDLE, WANDER, CHASE, ATTACK}
@export var resistances: Dictionary[DamageTypes.Type, float]
@export var gained_exp: int
@export var attack_speed: float
@export var dmg_amount: int
@export var dmg_type: DamageTypes.Type

@onready var health: Health = $Health
@onready var mesh: MeshInstance3D = $MeshInstance3D
@onready var collision: CollisionShape3D = $CollisionShape3D
@onready var idle_timer: Timer = $IdleTimer
@onready var attack_timer: Timer = $AttackTimer
@onready var detection_area: Area3D = $DetectionArea
signal died

var state: State
var death_tween: Tween
var direction: Vector3
var player: Player
func _ready() -> void:
	health.died.connect(die)
	state = State.IDLE
	direction = Vector3(0,0,0)
	idle_timer.timeout.connect(change_state)
	idle_timer.start(randi_range(4,8))
	detection_area.body_entered.connect(start_chase)
	detection_area.body_exited.connect(end_chase)

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	match self.state:
		State.WANDER:
			velocity.x = direction.x*SPEED
			velocity.z = direction.z*SPEED
			look_at(global_position+direction)
		State.IDLE:
			velocity.x = 0
			velocity.z = 0
		State.CHASE:
			var target = Vector3(player.global_position.x, self.global_position.y,player.global_position.z)
			direction = global_position.direction_to(target)
			look_at(target)
			velocity.x = direction.x*SPEED
			velocity.z = direction.z*SPEED
			if global_position.distance_to(target) <= 1.5:
				state = State.ATTACK
		State.ATTACK:
			var target = Vector3(player.global_position.x, self.global_position.y,player.global_position.z)
			if global_position.distance_to(target) > 1.5:
				state = State.CHASE
			else:
				velocity.x = 0
				velocity.z = 0
				look_at(target)
				if attack_timer.is_stopped():
					player.take_damage(dmg_amount, dmg_type)
					attack_timer.start(1 / attack_speed)
	move_and_slide()
	if is_on_wall() and state == State.WANDER:
		direction = get_wall_normal().rotated(Vector3.UP, randf_range(-PI/4, PI/4))

func take_damage(damage: int, damage_type: DamageTypes.Type) -> int:
	var res = minf(resistances.get(damage_type, 0.0), 1.0)
	var stat_exp = (mini(health.current_health,roundi(damage*(1-res))))
	health.reduce_health(roundi(damage * (1-res)))
	return stat_exp

func die():
	var mesh_material = mesh.get_active_material(0)
	collision.set_deferred("disabled", true)
	self.set_physics_process(false)
	death_tween = create_tween()
	death_tween.tween_property(mesh_material, "albedo_color", Color(Color.RED, 0.0), 1.0)
	death_tween.tween_callback(queue_free)
	died.emit(gained_exp)

func change_state() -> void:
	if state == State.IDLE:
		state = State.WANDER
		for i in range(8):
			direction = Vector3.FORWARD.rotated(Vector3.UP, randf() * TAU)
			if not test_move(global_transform, direction*1.5):
				break
			if i == 7:
				state = State.IDLE
	else:
		state = State.IDLE
	idle_timer.start(randi_range(4,8))
func start_chase(body: Node3D) -> void:
	if body is Player:
		idle_timer.stop()
		self.state = State.CHASE
		player = body

func end_chase(body: Node3D) -> void:
	if body is Player:
		idle_timer.start(randi_range(4,8))
		self.state = State.IDLE
