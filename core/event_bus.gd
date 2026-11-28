extends Node
## EventBus — kênh tín hiệu toàn cục (autoload "EventBus").
##
## QUY TẮC:
## - File này CHỈ khai báo signal, KHÔNG chứa logic.
## - Các hệ thống nói chuyện với nhau qua đây thay vì gọi thẳng vào nhau.
## - Thêm/sửa/xoá signal => cập nhật bảng EventBus trong docs/02 Kiến trúc tổng thể.md
##
## Mỗi signal ghi: [Phát bởi] -> [Nghe bởi]
@warning_ignore_start("unused_signal")

# ---------------------------------------------------------------- Player
## Player._ready -> ProgressionSystem
signal player_spawned(player: Node2D)
## Player (khi HealthComponent đổi) -> HUD
signal player_health_changed(current: float, maximum: float)
## Player._on_died -> Game
signal player_died
## Player (sau khi gán kỹ năng) -> HUD (thanh kỹ năng). skills: Array[SkillData], index = slot
signal player_skills_changed(skills: Array)
## Player (bắt đầu lướt) -> AudioSystem, VfxSpawner
signal player_dashed(position: Vector2, direction: Vector2)
## Player -> HUD (ô lướt trên thanh kỹ năng)
signal dash_cooldown_changed(remaining: float, total: float)
## Player (EquipmentComponent đổi đồ) -> HUD (thông báo). item_name rỗng = tháo
signal player_equipment_changed(slot: String, item_name: String)

# ---------------------------------------------------------------- Combat
## HurtboxComponent, StatusComponent (độc) -> VfxSpawner (hiện số sát thương)
signal damage_taken(target: Node2D, amount: float, position: Vector2, is_critical: bool)

## HurtboxComponent (khi phản ứng nguyên tố xảy ra) -> VfxSpawner (chữ bay), AudioSystem, GameFeel
signal reaction_triggered(reaction_name: String, position: Vector2, color: Color)

# ---------------------------------------------------------------- Enemy
## Enemy._on_died -> PickupSpawner (ngọc EXP), VfxSpawner, AudioSystem, GameFeel
signal enemy_died(enemy_id: StringName, position: Vector2, exp_reward: int)
## Enemy (rơi trang bị khi chết) -> PickupSpawner
signal equipment_dropped(item: EquipmentData, position: Vector2)
## Pickup (người chơi nhặt trang bị) -> Game (giữ chiến lợi phẩm khi thắng)
signal item_collected(item: EquipmentData)
## BossBrain (gọi đệ tử) -> WaveSpawner
signal enemy_spawn_requested(enemy: EnemyData, position: Vector2)
## Enemy (tier boss) -> HUD (thanh máu boss), AudioSystem (nhạc boss)
signal boss_spawned(boss_name: String, max_hp: float)
## Enemy (tier boss) -> HUD
signal boss_health_changed(current: float, maximum: float)
## BossBrain -> HUD, AudioSystem, GameFeel
signal boss_phase_changed(phase_index: int, phase_name: String)
## Enemy (tier boss chết) -> HUD, AudioSystem
signal boss_defeated

# ---------------------------------------------------------------- Progression
## Pickup (ngọc EXP được nhặt) -> ProgressionSystem
signal exp_collected(amount: int)
## ProgressionSystem -> HUD
signal exp_changed(current: int, required: int, level: int)
## ProgressionSystem -> Game (tạm dừng), LevelUpPanel (hiện lựa chọn). choices: Array[UpgradeData]
signal level_up(new_level: int, choices: Array)
## LevelUpPanel -> ProgressionSystem (áp nâng cấp), Game (bỏ tạm dừng)
signal upgrade_chosen(upgrade: UpgradeData)

# ---------------------------------------------------------------- Arena
## WaveSpawner -> HUD
signal wave_started(wave_number: int, total_waves: int)
## WaveSpawner (giết hết quái của 1 đợt) -> PickupSpawner (hút hết vật phẩm còn lại)
signal wave_cleared(wave_number: int)
## WaveSpawner -> Game
signal arena_cleared
## WaveSpawner (màn cuộn ngang) -> HUD: open = hết quái nhóm này, được đi tiếp sang phải ("TIẾN LÊN →")
signal stage_gate_changed(open: bool)

# ---------------------------------------------------------------- Skill
## SkillCasterComponent (của Player) -> HUD
signal skill_cooldown_changed(slot: int, remaining: float, total: float)
## SkillCasterComponent (mọi phe) -> AudioSystem (âm thanh ra chiêu)
signal skill_cast(skill: SkillData, position: Vector2)

# ---------------------------------------------------------------- Pickup
## Hệ thống bất kỳ (thùng gỗ vỡ...) -> PickupSpawner: rơi ra bình máu
signal heal_dropped(amount: float, position: Vector2)
## Pickup (khi được nhặt) -> AudioSystem. kind: &"exp" | &"heal" | &"item"
signal pickup_collected(kind: StringName, position: Vector2)

# ---------------------------------------------------------------- VFX
## SkillEffect, SkillCasterComponent -> VfxSpawner
signal vfx_requested(scene: PackedScene, position: Vector2, rotation: float)
## GameFeel -> ShakeCamera (rung màn hình)
signal camera_shake_requested(strength: float, duration: float)

# ---------------------------------------------------------------- Game flow
## Game, MainMenu, Enemy (boss) -> AudioSystem. track: &"menu" | &"battle" | &"boss"
signal music_requested(track: StringName)
## UI (bấm nút) -> AudioSystem
signal ui_sound_requested
## Hệ thống bất kỳ -> HUD (dòng thông báo giữa màn hình)
signal toast_requested(text: String)
## Game -> EndScreen
signal game_ended(victory: bool)
## Game (ngay trước game_ended) -> EndScreen. summary: { victory, seconds, kills, level, arena_name,
##   newly_cleared, new_best, unlocked: Array[String] }
signal run_finished(summary: Dictionary)
## EndScreen, PauseMenu -> App (chơi lại trận vừa rồi)
signal restart_requested
## MainMenu -> App (bắt đầu trận với lớp + đấu trường đã chọn)
signal play_requested(character: CharacterData, arena: ArenaData)
## PauseMenu, EndScreen -> App
signal main_menu_requested
## MainMenu -> App
signal quit_requested
## PauseMenu (phím Esc / nút Tiếp tục) -> Game (Game quyết định có dừng được không)
signal pause_toggle_requested
## Game -> PauseMenu (mở/đóng menu tạm dừng)
signal pause_menu_changed(open: bool)
## GameSettings -> GameFeel, SettingsPanel
signal settings_changed

# ---------------------------------------------------------------- NPC
## Npc -> DialogueBox (hiện hội thoại), Game (tạm dừng). offer_text rỗng = không có lựa chọn
signal dialogue_requested(npc_id: StringName, speaker: String, lines: PackedStringArray, offer_text: String)
## DialogueBox -> Npc (áp dịch vụ nếu đồng ý), Game (bỏ tạm dừng)
signal dialogue_closed(npc_id: StringName, accepted: bool)
