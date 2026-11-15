class_name Player
extends CharacterBody2D
## Người chơi. Nhiệm vụ: đọc input -> di chuyển / gọi SkillCaster. Mọi logic khác nằm trong component.
## Dữ liệu: CharacterData (data/characters/*.tres) gán vào [member data] trước khi add_child.

@export var data: CharacterData

@onready var stats: StatsComponent = $StatsComponent
@onready var health: HealthComponent = $HealthComponent
@onready var status: StatusComponent = $StatusComponent
@onready var hurtbox: HurtboxComponent = $HurtboxComponent
@onready var caster: SkillCasterComponent = $SkillCasterComponent
@onready var equipment: EquipmentComponent = $EquipmentComponent
@onready var anim: AnimationComponent = $AnimationComponent
@onready var camera: Camera2D = $Camera2D

## Hướng đang nhìn (dùng cho animation 8 hướng).
var facing := Vector2.DOWN


func _ready() -> void:
	add_to_group(Groups.PLAYER)
	collision_layer = PhysicsLayers.PLAYER
	collision_mask = PhysicsLayers.WORLD

	health.health_changed.connect(_on_health_changed)
	health.died.connect(_on_died)

	anim.sprite.sprite_frames = data.sprite_frames
	hurtbox.invincibility_time = data.invincibility_time
	stats.setup(data.base_stats)
	equipment.equip_all(data.starting_equipment)
	caster.setup(data.basic_attack, data.skills)

	EventBus.player_spawned.emit(self)


func set_camera_limits(bounds: Rect2) -> void:
	camera.limit_left = int(bounds.position.x)
	camera.limit_top = int(bounds.position.y)
	camera.limit_right = int(bounds.end.x)
	camera.limit_bottom = int(bounds.end.y)
	camera.reset_smoothing()


func _physics_process(delta: float) -> void:
	if health.is_dead:
		return
	var input := Vector2.ZERO
	if not status.is_stunned():
		input = Input.get_vector(GameInput.MOVE_LEFT, GameInput.MOVE_RIGHT, GameInput.MOVE_UP, GameInput.MOVE_DOWN)
	var target_velocity := input * stats.get_stat(StatIds.MOVE_SPEED)
	velocity = velocity.move_toward(target_velocity, data.acceleration * delta)
	move_and_slide()
	if not input.is_zero_approx():
		facing = input

	if not status.is_stunned():
		if Input.is_action_pressed(GameInput.ATTACK):
			_cast(SkillCasterComponent.BASIC_SLOT)
		if Input.is_action_pressed(GameInput.SKILL_1):
			_cast(1)

	anim.update_locomotion(velocity, facing)


func _cast(slot: int) -> void:
	var direction := _aim_direction()
	if caster.try_cast(slot, direction):
		facing = direction
		anim.play_action(&"attack", direction)


## Ngắm theo chuột; nếu chuột trùng vị trí nhân vật thì dùng hướng đang nhìn.
func _aim_direction() -> Vector2:
	var to_mouse := get_global_mouse_position() - (global_position + caster.cast_offset)
	return to_mouse.normalized() if to_mouse.length() > 4.0 else facing


func _on_health_changed(current: float, maximum: float) -> void:
	EventBus.player_health_changed.emit(current, maximum)


func _on_died() -> void:
	remove_from_group(Groups.PLAYER)
	hurtbox.set_enabled(false)
	status.clear_all()
	velocity = Vector2.ZERO
	anim.play_action(&"death", facing)
	EventBus.player_died.emit()
