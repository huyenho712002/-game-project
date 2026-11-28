---
tags: [game, kien-truc]
---
# 02 Kiến trúc tổng thể

## Ba tầng

```mermaid
flowchart TB
    subgraph CORE["CORE — khung xương"]
        APP[App<br/>menu ↔ trận]
        SAVE[SaveGame + GameSettings]
        EB[EventBus<br/>loa phát thanh]
        GI[GameInput<br/>phím]
        GAME[Game<br/>scene gốc, pause]
    end
    subgraph SYS["SYSTEMS — các ngăn kéo độc lập"]
        CH[Character] --- CB[Combat]
        SK[Skill] --- ST[Status]
        EN[Enemy AI] --- AN[Animation]
        EQ[Equipment] --- PR[Progression]
        AR[Arena] --- VX[VFX]
        PK[Pickup] --- AU[Audio]
        PR2[Props] --- NPC[NPC]
    end
    subgraph DATA["DATA — nội dung (.tres)"]
        D1[characters] --- D2[enemies]
        D3[skills] --- D4[status]
        D5[equipment] --- D6[upgrades]
        D7[arenas] --- D8[progression]
        D9[pickups] --- D10[audio, feel]
    end
    UI[UI — menu chính, HUD, tạm dừng, cài đặt, hội thoại, kết thúc]
    DATA --> SYS
    SYS <--> EB
    UI <--> EB
    APP --> GAME
    GAME --> SYS
```

**Luật phụ thuộc**
- `core/` không phụ thuộc gì (trừ kiểu dữ liệu trong chữ ký signal).
- `systems/` dùng `core/`, dùng **component công khai** của hệ thống khác, hoặc EventBus.
- `ui/` **chỉ** dùng EventBus.
- `data/` chỉ là tài nguyên, không có logic.

## Thực thể = ghép component

Player và Enemy đều được ghép từ các component nhỏ (mỗi cái thuộc 1 hệ thống):

| Component | Hệ thống | Nhiệm vụ |
|---|---|---|
| `StatsComponent` | [[Character System]] | Chỉ số gốc + modifier |
| `HealthComponent` | [[Character System]] | Máu, chết |
| `StatusComponent` | [[Status System]] | Độc, chậm, choáng |
| `HurtboxComponent` | [[Combat System]] | Nhận đòn |
| `HitboxComponent` | [[Combat System]] | Gây đòn (chém, đạn, chạm) |
| `SkillCasterComponent` | [[Skill System]] | Kỹ năng + hồi chiêu |
| `EquipmentComponent` | [[Equipment System]] | Trang bị |
| `AnimationComponent` | [[Animation System]] | Chọn animation 8 hướng |
| `VisualFeedbackComponent` | [[VFX System]] | Nháy trắng, nhuộm màu |

## Luồng một đòn đánh

```mermaid
sequenceDiagram
    participant P as Player
    participant SC as SkillCaster
    participant FX as MeleeSlash (SkillEffect)
    participant HB as Hitbox
    participant HU as Hurtbox (quái)
    participant EB as EventBus
    P->>SC: try_cast(slot, hướng)
    SC->>FX: setup(context) + add vào Effects
    FX->>HB: configure_hitbox(sát thương, đẩy lùi, hiệu ứng)
    HB->>HU: receive_hit(DamageInfo)
    HU->>HU: DamageCalculator → Health.take_damage → Status.apply
    HU->>EB: damage_taken
    EB-->>VFX: số sát thương
    Note over HU: nếu hết máu → Enemy phát enemy_died
    EB-->>Progression: cộng EXP
```

## EventBus

File: `core/event_bus.gd`. **Thêm/sửa signal phải cập nhật bảng này.**

| Signal | Phát bởi | Nghe bởi |
|---|---|---|
| `player_spawned(player)` | Player | ProgressionSystem |
| `player_health_changed(current, maximum)` | Player | HUD |
| `player_died()` | Player | Game |
| `player_skills_changed(skills)` | Player | HUD (thanh kỹ năng) |
| `player_dashed(position, direction)` | Player | AudioSystem, VfxSpawner, GameFeel |
| `dash_cooldown_changed(remaining, total)` | Player (DashComponent) | HUD |
| `player_equipment_changed(slot, item_name)` | Player | HUD (thông báo) |
| `damage_taken(target, amount, position, is_critical)` | HurtboxComponent, StatusComponent | VfxSpawner, GameFeel, AudioSystem |
| `enemy_died(enemy_id, position, exp_reward)` | Enemy | PickupSpawner, VfxSpawner, AudioSystem, GameFeel |
| `equipment_dropped(item, position)` | Enemy | PickupSpawner |
| `item_collected(item)` | Pickup | Game (Kho đồ khi thắng) |
| `enemy_spawn_requested(enemy, position)` | BossBrain | WaveSpawner |
| `boss_spawned(boss_name, max_hp)` | Enemy (boss) | HUD, AudioSystem |
| `boss_health_changed(current, maximum)` | Enemy (boss) | HUD |
| `boss_phase_changed(phase_index, phase_name)` | BossBrain | HUD, AudioSystem, GameFeel |
| `boss_defeated()` | Enemy (boss) | HUD |
| `reaction_triggered(reaction_name, position, color)` | HurtboxComponent | VfxSpawner, AudioSystem, GameFeel |
| `exp_collected(amount)` | Pickup | ProgressionSystem |
| `exp_changed(current, required, level)` | ProgressionSystem | HUD |
| `level_up(new_level, choices)` | ProgressionSystem | Game (pause), LevelUpPanel |
| `upgrade_chosen(upgrade)` | LevelUpPanel | ProgressionSystem, Game (bỏ pause) |
| `wave_started(wave_number, total_waves)` | WaveSpawner | HUD |
| `wave_cleared(wave_number)` | WaveSpawner | PickupSpawner |
| `arena_cleared()` | WaveSpawner | Game |
| `stage_gate_changed(open)` | WaveSpawner (màn cuộn ngang) | HUD ("TIẾN LÊN ➜") |
| `skill_cooldown_changed(slot, remaining, total)` | SkillCasterComponent (Player) | HUD |
| `skill_cast(skill, position)` | SkillCasterComponent | AudioSystem |
| `heal_dropped(amount, position)` | (vật thể môi trường) | PickupSpawner |
| `pickup_collected(kind, position)` | Pickup | AudioSystem |
| `vfx_requested(scene, position, rotation)` | SkillEffect, SkillCasterComponent | VfxSpawner |
| `camera_shake_requested(strength, duration)` | GameFeel | ShakeCamera |
| `music_requested(track)` | Game | AudioSystem |
| `ui_sound_requested()` | UI | AudioSystem |
| `toast_requested(text)` | (bất kỳ) | HUD |
| `run_finished(summary)` | Game | EndScreen |
| `play_requested(character, arena)` | MainMenu | App |
| `main_menu_requested()` | PauseMenu, EndScreen | App |
| `quit_requested()` | MainMenu | App |
| `pause_toggle_requested()` | PauseMenu | Game |
| `pause_menu_changed(open)` | Game | PauseMenu |
| `settings_changed()` | GameSettings | GameFeel |
| `dialogue_requested(npc_id, speaker, lines, offer_text)` | Npc | DialogueBox, Game |
| `dialogue_closed(npc_id, accepted)` | DialogueBox | Npc, Game |
| `game_ended(victory)` | Game | EndScreen, AudioSystem |
| `restart_requested()` | EndScreen, PauseMenu | App |

## Autoload (singleton)
| Tên | File | Ghi chú |
|---|---|---|
| `EventBus` | `core/event_bus.gd` | chỉ có signal |
| `GameInput` | `core/game_input.gd` | đăng ký phím lúc khởi động |

Không thêm autoload mới khi chưa thống nhất.

## Va chạm (Physics layers)
| Layer | Tên | Ai nằm trên |
|---|---|---|
| 1 | world | tường đấu trường |
| 2 | player | thân người chơi |
| 3 | enemy | thân quái |
| 4 | player_hurtbox | vùng nhận đòn người chơi |
| 5 | enemy_hurtbox | vùng nhận đòn quái |

Quái va chạm với tường + quái khác, **không** chặn người chơi (đi xuyên, gây sát thương chạm).
