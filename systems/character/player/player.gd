class_name Player
extends CharacterBody2D
## Người chơi. Nhiệm vụ: đọc input -> di chuyển / lướt / gọi SkillCaster. Mọi logic khác nằm trong component.
## Dữ liệu: CharacterData (data/characters/*.tres) gán vào [member data] trước khi add_child.
## Ngắm: ra đòn bằng chuột -> theo chuột; bằng bàn phím -> theo hướng nhìn + tự ngắm quái gần (aim assist).

@export var data: CharacterData

## Viền đen 1 pixel + ánh viền — tách nhân vật khỏi nền.
const OUTLINE_MATERIAL := preload("res://assets/shaders/character_outline.tres")

@onready var stats: StatsComponent = $StatsComponent
@onready var health: HealthComponent = $HealthComponent
@onready var status: StatusComponent = $StatusComponent
@onready var hurtbox: HurtboxComponent = $HurtboxComponent
@onready var caster: SkillCasterComponent = $SkillCasterComponent
@onready var equipment: EquipmentComponent = $EquipmentComponent
@onready var anim: AnimationComponent = $AnimationComponent
@onready var dash: DashComponent = $DashComponent
@onready var camera: Camera2D = $Camera2D
@onready var shadow: Sprite2D = $Shadow

## Hướng đang nhìn (dùng cho animation 8 hướng).
var facing := Vector2.DOWN
## Nhảy: thời gian đã bay (-1 = đang đứng đất).
var _jump_t := -1.0
var _shadow_base := Vector2.ONE


func _ready() -> void:
	add_to_group(Groups.PLAYER)
	collision_layer = PhysicsLayers.PLAYER
	collision_mask = PhysicsLayers.WORLD

	health.health_changed.connect(_on_health_changed)
	health.damaged.connect(_on_damaged)
	health.died.connect(_on_died)
	dash.dash_started.connect(_on_dash_started)

	anim.sprite.sprite_frames = data.sprite_frames
	anim.sprite.position = data.sprite_offset
	anim.sprite.scale = Vector2.ONE * data.sprite_scale
	anim.sprite.material = OUTLINE_MATERIAL
	caster.cast_offset = data.cast_offset
	var hurt_rect := RectangleShape2D.new()
	hurt_rect.size = data.hurtbox_size
	var hurt_shape := hurtbox.get_node(^"CollisionShape2D") as CollisionShape2D
	hurt_shape.shape = hurt_rect
	hurt_shape.position = Vector2(0, -data.hurtbox_size.y / 2.0)
	shadow.scale *= data.sprite_scale
	_shadow_base = shadow.scale
	hurtbox.invincibility_time = data.invincibility_time
	stats.setup(data.base_stats)
	dash.setup(data)
	equipment.equip_all(data.starting_equipment)
	equipment.equipment_changed.connect(_on_equipment_changed)
	caster.setup(data.basic_attack, data.skills)

	EventBus.player_spawned.emit(self)
	EventBus.player_skills_changed.emit(caster.get_all_skills())


## Arena gọi khi đặt người chơi vào bản đồ: nhân độ sáng đèn quanh người (bản đồ tuyết sáng → giảm).
func set_light_scale(factor: float) -> void:
	var light := get_node_or_null(^"Light") as PointLight2D
	if light:
		light.energy *= factor


## 2.5D (Arena gọi theo vị trí y): thu nhỏ hình + bóng khi đứng xa. 1 = cỡ gốc.
func set_depth_scale(depth: float) -> void:
	anim.sprite.scale = Vector2.ONE * data.sprite_scale * depth
	anim.sprite.position = data.sprite_offset * depth
	shadow.scale = _shadow_base * depth


## [param snap] = true: camera nhảy ngay tới chỗ mới (vào trận); false: trượt mượt (màn cuộn ngang khoá/mở).
func set_camera_limits(bounds: Rect2, snap: bool = true) -> void:
	camera.limit_left = int(bounds.position.x)
	camera.limit_top = int(bounds.position.y)
	camera.limit_right = int(bounds.end.x)
	camera.limit_bottom = int(bounds.end.y)
	if snap:
		camera.reset_smoothing()


func is_airborne() -> bool:
	return _jump_t >= 0.0


func _update_jump(delta: float) -> void:
	if _jump_t < 0.0:
		if data.jump_height > 0.0 and Input.is_action_just_pressed(GameInput.JUMP) and not dash.is_dashing():
			_jump_t = 0.0
			hurtbox.grant_invincibility(data.jump_time * 0.8)
			anim.play_action(&"jump", facing)
		return
	_jump_t += delta
	var k := _jump_t / data.jump_time
	if k >= 1.0:
		_jump_t = -1.0
		anim.sprite.position = data.sprite_offset
		anim.play_action(&"land", facing)
		return
	anim.sprite.position = data.sprite_offset + Vector2(0, -sin(k * PI) * data.jump_height)


func _physics_process(delta: float) -> void:
	if health.is_dead:
		return
	var stunned := status.is_stunned()
	if not stunned:
		_update_jump(delta)
	var input := Vector2.ZERO
	if not stunned:
		input = Input.get_vector(GameInput.MOVE_LEFT, GameInput.MOVE_RIGHT, GameInput.MOVE_UP, GameInput.MOVE_DOWN)
		if Input.is_action_just_pressed(GameInput.DASH):
			dash.try_dash(input if not input.is_zero_approx() else facing)

	if dash.is_dashing():
		velocity = dash.get_velocity()
		move_and_slide()
		anim.update_locomotion(velocity, facing)
		return

	var target_velocity := input * stats.get_stat(StatIds.MOVE_SPEED)
	velocity = velocity.move_toward(target_velocity, data.acceleration * delta)
	move_and_slide()
	if not input.is_zero_approx():
		facing = input

	if not stunned:
		for slot in caster.slot_count():
			if slot < GameInput.SKILL_ACTIONS.size() and Input.is_action_pressed(GameInput.SKILL_ACTIONS[slot]):
				_cast(slot)

	anim.update_locomotion(velocity, facing)


func _cast(slot: int) -> void:
	if not caster.is_ready(slot):
		return
	var direction := _aim_direction()
	if caster.try_cast(slot, direction):
		facing = direction
		anim.play_action(&"attack", direction)


func _aim_direction() -> Vector2:
	if GameInput.is_mouse_aiming():
		var to_mouse := get_global_mouse_position() - (global_position + caster.cast_offset)
		return to_mouse.normalized() if to_mouse.length() > 4.0 else facing
	return _assisted_aim(facing.normalized())


## Tìm quái gần nhất nằm trong hình nón trước mặt; không có thì giữ hướng nhìn.
func _assisted_aim(direction: Vector2) -> Vector2:
	if data.aim_assist_range <= 0.0:
		return direction
	var origin := global_position + caster.cast_offset
	var best := direction
	var best_distance := data.aim_assist_range
	var max_angle := deg_to_rad(data.aim_assist_angle)
	for enemy: Node2D in get_tree().get_nodes_in_group(Groups.ENEMY):
		var to_enemy := enemy.global_position + caster.cast_offset - origin
		var distance := to_enemy.length()
		if distance < best_distance and absf(direction.angle_to(to_enemy)) <= max_angle:
			best_distance = distance
			best = to_enemy.normalized()
	return best


func _on_dash_started(direction: Vector2) -> void:
	facing = direction
	EventBus.player_dashed.emit(global_position, direction)


func _on_equipment_changed(slot: String, item: EquipmentData) -> void:
	EventBus.player_equipment_changed.emit(slot, item.display_name if item else "")


func _on_health_changed(current: float, maximum: float) -> void:
	EventBus.player_health_changed.emit(current, maximum)


func _on_damaged(_amount: float) -> void:
	if not health.is_dead:
		anim.play_action(&"hurt", facing)


func _on_died() -> void:
	remove_from_group(Groups.PLAYER)
	hurtbox.set_enabled(false)
	status.clear_all()
	velocity = Vector2.ZERO
	anim.play_action(&"death", facing)
	EventBus.player_died.emit()
