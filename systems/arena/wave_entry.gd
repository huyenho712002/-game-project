class_name WaveEntry
extends Resource
## Một nhóm quái trong một đợt: loại quái + số lượng + nhịp sinh.

@export var enemy: EnemyData
@export var count := 5
## Giây giữa 2 con liên tiếp.
@export var spawn_interval := 0.8
## Chờ bao lâu (giây) kể từ đầu đợt mới bắt đầu sinh nhóm này.
@export var start_delay := 0.0
