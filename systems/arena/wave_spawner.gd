class_name WaveSpawner
extends Node
## Sinh quái theo ArenaData.waves. Dùng đồng hồ riêng trong _process (tự dừng khi game pause).
## Đợt kết thúc = hàng chờ rỗng + không còn quái sống (group Groups.ENEMY).
## Màn cuộn ngang (ArenaData.scroll_stage): đợt i bắt đầu khi người chơi đi tới encounter_x[i] → khoá màn hình,
## quái tràn vào từ 2 mép; hết quái → mở khoá + báo HUD "TIẾN LÊN".

const ENEMY_SCENE := preload("res://systems/enemy_ai/enemy.tscn")
const MAX_SPAWN_TRIES := 12
## Chờ trước đợt đầu tiên (giây) để người chơi định hướng.
const FIRST_WAVE_DELAY := 1.5

var _data: ArenaData
var _arena: Arena
var _wave_index := -1
var _clock := 0.0
## Hàng chờ: [{ "at": float, "enemy": EnemyData }] — sắp xếp theo "at".
var _queue: Array[Dictionary] = []
## Thời điểm bắt đầu đợt kế (-1 = chưa hẹn).
var _next_wave_at := -1.0
## Thời điểm báo thắng (-1 = chưa hẹn).
var _victory_at := -1.0
var _running := false
## Màn cuộn ngang: đang chờ người chơi đi tới điểm kích hoạt đợt kế.
var _waiting_trigger := false
var _rng := RandomNumberGenerator.new()


func setup(data: ArenaData, arena: Arena) -> void:
	_data = data
	_arena = arena
	_rng.randomize()
	EventBus.enemy_spawn_requested.connect(_on_enemy_spawn_requested)


## Bắt đầu sinh quái. [param first_wave]: bắt đầu từ đợt này (0 = đợt đầu; dùng để thử nhanh boss).
func start(first_wave: int = 0) -> void:
	_running = true
	_wave_index = clampi(first_wave, 0, maxi(0, _data.waves.size() - 1)) - 1
	if _data.scroll_stage:
		_waiting_trigger = true
		EventBus.stage_gate_changed.emit(true)
	else:
		_next_wave_at = _clock + FIRST_WAVE_DELAY


func _process(delta: float) -> void:
	if not _running:
		return
	_clock += delta
	if _victory_at >= 0.0:
		if _clock >= _victory_at:
			_victory_at = -1.0
			_running = false
			EventBus.arena_cleared.emit()
		return

	while not _queue.is_empty() and _queue[0]["at"] <= _clock:
		_spawn(_queue.pop_front()["enemy"])

	if _waiting_trigger:
		var player := get_tree().get_first_node_in_group(Groups.PLAYER) as Node2D
		var next := _wave_index + 1
		if player and next < _data.encounter_x.size() and player.global_position.x >= _data.encounter_x[next]:
			_waiting_trigger = false
			_arena.lock_screen(_data.encounter_x[next])
			EventBus.stage_gate_changed.emit(false)
			_start_next_wave()
		return

	if _next_wave_at >= 0.0:
		if _clock >= _next_wave_at:
			_next_wave_at = -1.0
			_start_next_wave()
	elif _queue.is_empty() and get_tree().get_nodes_in_group(Groups.ENEMY).is_empty():
		_on_wave_finished()


func _start_next_wave() -> void:
	_wave_index += 1
	EventBus.wave_started.emit(_wave_index + 1, _data.waves.size())
	for entry in _data.waves[_wave_index].entries:
		if entry.enemy == null:
			continue
		for i in entry.count:
			_queue.append({"at": _clock + entry.start_delay + i * entry.spawn_interval, "enemy": entry.enemy})
	_queue.sort_custom(func(a: Dictionary, b: Dictionary) -> bool: return a["at"] < b["at"])


func _on_wave_finished() -> void:
	EventBus.wave_cleared.emit(_wave_index + 1)
	if _wave_index + 1 >= _data.waves.size():
		_victory_at = _clock + _data.victory_delay
	elif _data.scroll_stage:
		_arena.unlock_screen()
		_waiting_trigger = true
		EventBus.stage_gate_changed.emit(true)
	else:
		_next_wave_at = _clock + _data.time_between_waves


## Quái khác (boss) gọi đệ tử: sinh ngay tại vị trí yêu cầu (giữ trong sân đấu).
func _on_enemy_spawn_requested(enemy_data: EnemyData, at: Vector2) -> void:
	if not _running or enemy_data == null:
		return
	var enemy := ENEMY_SCENE.instantiate() as Enemy
	enemy.data = enemy_data
	var area := _arena.get_bounds().grow(-_data.spawn_margin)
	_arena.add_entity.call_deferred(enemy, Vector2(clampf(at.x, area.position.x, area.end.x), clampf(at.y, area.position.y, area.end.y)))


func _spawn(enemy_data: EnemyData) -> void:
	var enemy := ENEMY_SCENE.instantiate() as Enemy
	enemy.data = enemy_data
	_arena.add_entity(enemy, _pick_spawn_position())


func _pick_spawn_position() -> Vector2:
	var area := _arena.get_bounds().grow(-_data.spawn_margin)
	if _data.scroll_stage:
		# tràn vào từ mép trái/phải khung đang xem, ở độ sâu ngẫu nhiên trong dải đường
		var view := _arena.get_view_rect()
		var from_right := _rng.randf() < 0.6
		var x := view.end.x + 30.0 if from_right else view.position.x - 30.0
		return Vector2(clampf(x, area.position.x, area.end.x), _rng.randf_range(area.position.y, area.end.y))
	var player := get_tree().get_first_node_in_group(Groups.PLAYER) as Node2D
	var best := area.get_center()
	var best_distance := -1.0
	for i in MAX_SPAWN_TRIES:
		var candidate := Vector2(
			_rng.randf_range(area.position.x, area.end.x),
			_rng.randf_range(area.position.y, area.end.y))
		if player == null:
			return candidate
		var distance := candidate.distance_to(player.global_position)
		if distance >= _data.min_spawn_distance:
			return candidate
		if distance > best_distance:
			best = candidate
			best_distance = distance
	return best
