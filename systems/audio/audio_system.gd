class_name AudioSystem
extends Node
## Âm thanh: nghe EventBus -> phát hiệu ứng (kênh SFX) và nhạc nền (kênh Music).
## Không hệ thống nào tự phát âm thanh — muốn có tiếng thì phát sự kiện, hoặc gán cast_sound cho SkillData.
## Chạy cả khi game tạm dừng (âm thanh bấm nút, lên cấp).

@export var bank: SoundBank

var _voices: Array[AudioStreamPlayer] = []
var _next_voice := 0
var _music: AudioStreamPlayer
var _last_played: Dictionary = {}


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	AudioBuses.ensure()
	for i in bank.max_voices:
		var player := AudioStreamPlayer.new()
		player.bus = AudioBuses.SFX
		add_child(player)
		_voices.append(player)
	_music = AudioStreamPlayer.new()
	_music.bus = AudioBuses.MUSIC
	_music.volume_db = linear_to_db(bank.music_volume)
	_music.finished.connect(_music.play)
	add_child(_music)

	EventBus.skill_cast.connect(_on_skill_cast)
	EventBus.damage_taken.connect(_on_damage_taken)
	EventBus.enemy_died.connect(func(_id: StringName, _p: Vector2, _e: int) -> void: play(bank.enemy_death))
	EventBus.player_dashed.connect(func(_p: Vector2, _d: Vector2) -> void: play(bank.dash))
	EventBus.level_up.connect(func(_l: int, _c: Array) -> void: play(bank.level_up))
	EventBus.pickup_collected.connect(_on_pickup_collected)
	EventBus.wave_started.connect(func(_n: int, _t: int) -> void: play(bank.wave_start))
	EventBus.game_ended.connect(_on_game_ended)
	EventBus.ui_sound_requested.connect(func() -> void: play(bank.ui_click))
	EventBus.music_requested.connect(_on_music_requested)
	EventBus.boss_spawned.connect(func(_n: String, _hp: float) -> void:
		play_music(bank.boss_music)
		play(bank.boss_roar, 0.0))
	EventBus.boss_phase_changed.connect(func(index: int, _n: String) -> void:
		if index > 0:
			play(bank.boss_roar, 0.05))
	EventBus.reaction_triggered.connect(func(_n: String, _p: Vector2, _c: Color) -> void: play(bank.reaction, 0.0))


func _exit_tree() -> void:
	# Dừng hết trước khi thoát — tránh rò rỉ AudioStreamPlayback lúc tắt game.
	for voice in _voices:
		voice.stop()
		voice.stream = null
	_music.stop()
	_music.stream = null


## Phát 1 hiệu ứng âm thanh. pitch_jitter: lệch cao độ ngẫu nhiên cho đỡ nhàm.
func play(stream: AudioStream, pitch_jitter: float = 0.06) -> void:
	if stream == null:
		return
	var now := Time.get_ticks_msec() / 1000.0
	if now - float(_last_played.get(stream, -1.0)) < bank.repeat_cooldown:
		return
	_last_played[stream] = now
	var voice := _voices[_next_voice]
	_next_voice = (_next_voice + 1) % _voices.size()
	voice.stream = stream
	voice.pitch_scale = 1.0 + randf_range(-pitch_jitter, pitch_jitter)
	voice.play()


## Đổi nhạc nền (null = tắt). Không phát lại nếu đang phát đúng bài đó.
func play_music(stream: AudioStream) -> void:
	if stream == null:
		_music.stop()
		return
	if _music.stream == stream and _music.playing:
		return
	_music.stream = stream
	_music.play()


func _on_music_requested(track: StringName) -> void:
	match track:
		&"menu":
			play_music(bank.menu_music)
		&"battle":
			play_music(bank.battle_music)
		&"boss":
			play_music(bank.boss_music)
		_:
			play_music(null)


func _on_skill_cast(skill: SkillData, _position: Vector2) -> void:
	play(skill.cast_sound, 0.08)


func _on_damage_taken(target: Node2D, _amount: float, _position: Vector2, _is_critical: bool) -> void:
	if is_instance_valid(target) and target.is_in_group(Groups.PLAYER):
		play(bank.player_hurt, 0.03)
	else:
		play(bank.hit, 0.15)


func _on_pickup_collected(kind: StringName, _position: Vector2) -> void:
	match kind:
		&"exp":
			play(bank.pickup_exp, 0.12)
		&"heal":
			play(bank.pickup_heal)
		&"item":
			play(bank.pickup_item)


func _on_game_ended(victory: bool) -> void:
	play_music(null)
	play(bank.victory if victory else bank.defeat, 0.0)
