class_name GameFeel
extends Node
## Cảm giác đánh: nghe sự kiện chiến đấu -> yêu cầu rung màn hình (EventBus.camera_shake_requested)
## và dừng hình ngắn (hit-stop) bằng Engine.time_scale. KHÔNG dùng get_tree().paused.
## Thông số: GameFeelData (data/feel/game_feel.tres).

@export var data: GameFeelData

## Tắt rung (cài đặt trợ năng) — đọc từ GameSettings.
var shake_enabled := true

var _hitstop_until := 0.0
var _last_hitstop := -100.0


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	_read_settings()
	EventBus.settings_changed.connect(_read_settings)
	EventBus.damage_taken.connect(_on_damage_taken)
	EventBus.enemy_died.connect(_on_enemy_died)
	EventBus.player_dashed.connect(_on_player_dashed)
	EventBus.boss_phase_changed.connect(func(index: int, _n: String) -> void:
		if index > 0:
			_shake(data.big_kill_shake, data.big_kill_shake_time))
	EventBus.reaction_triggered.connect(func(_n: String, _p: Vector2, _c: Color) -> void: _shake(data.reaction_shake, data.reaction_shake_time))


func _read_settings() -> void:
	shake_enabled = bool(GameSettings.get_value(GameSettings.SCREEN_SHAKE))


func _exit_tree() -> void:
	Engine.time_scale = 1.0


func _process(_delta: float) -> void:
	if _hitstop_until > 0.0 and _now() >= _hitstop_until:
		_hitstop_until = 0.0
		Engine.time_scale = 1.0


func _on_damage_taken(target: Node2D, amount: float, _position: Vector2, _is_critical: bool) -> void:
	if is_instance_valid(target) and target.is_in_group(Groups.PLAYER):
		_shake(data.player_hurt_shake, data.player_hurt_shake_time)
		_hitstop(data.player_hurt_hitstop)
	elif amount >= data.heavy_hit_damage:
		_shake(data.heavy_hit_shake, data.heavy_hit_shake_time)
		_hitstop(data.heavy_hit_hitstop)


func _on_enemy_died(_id: StringName, _position: Vector2, exp_reward: int) -> void:
	if exp_reward >= data.big_kill_exp:
		_shake(data.big_kill_shake, data.big_kill_shake_time)
		_hitstop(data.big_kill_hitstop)
	else:
		_shake(data.kill_shake, data.kill_shake_time)


func _on_player_dashed(_position: Vector2, _direction: Vector2) -> void:
	_shake(data.dash_shake, data.dash_shake_time)


func _shake(strength: float, duration: float) -> void:
	if shake_enabled:
		EventBus.camera_shake_requested.emit(strength, duration)


func _hitstop(duration: float) -> void:
	if duration <= 0.0 or get_tree().paused:
		return
	var now := _now()
	if now - _last_hitstop < data.hitstop_min_interval:
		return
	_last_hitstop = now
	_hitstop_until = maxf(_hitstop_until, now + duration)
	Engine.time_scale = data.hitstop_time_scale


## Thời gian thực (không bị Engine.time_scale ảnh hưởng).
func _now() -> float:
	return Time.get_ticks_msec() / 1000.0
