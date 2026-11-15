---
tags: [he-thong]
trang-thai: chay
thu-muc: systems/audio/
---
# Audio System
*Hiệu ứng âm thanh + nhạc nền*

## File
| File | Nhiệm vụ |
|---|---|
| `sound_bank.gd` | `SoundBank` — bảng sự kiện → file âm thanh |
| `audio_system.gd` | `AudioSystem` — nghe EventBus, phát âm (kênh SFX) và nhạc (kênh Music) |
| `core/audio_buses.gd` | `AudioBuses` — tên kênh, tạo kênh, đặt âm lượng |

Dữ liệu: `data/audio/sound_bank.tres`. Âm thanh ra chiêu: trường `cast_sound` trong từng `SkillData`.

## Luật
- Không hệ thống nào tự tạo `AudioStreamPlayer` → phát sự kiện EventBus, AudioSystem lo phần tiếng.
- Cùng 1 âm không phát lại trong `repeat_cooldown` giây; tối đa `max_voices` âm cùng lúc.

## Tín hiệu EventBus
Nghe: `skill_cast`, `damage_taken`, `enemy_died`, `player_dashed`, `level_up`, `pickup_collected`, `wave_started`, `game_ended`, `music_requested`, `ui_sound_requested`

## Âm thanh tạm
`tools/generate_placeholder_sfx.gd` tổng hợp `.wav` vào `assets/audio/sfx/` và `assets/audio/music/`.
Có âm thật → ghi đè file cùng tên. **Không chạy lại** tool sau khi đã có âm thật.
