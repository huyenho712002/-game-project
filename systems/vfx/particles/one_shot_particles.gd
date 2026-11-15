extends CPUParticles2D
## Hạt bắn một lần rồi tự xoá. Dùng cho mọi scene trong systems/vfx/particles/.


func _ready() -> void:
	one_shot = true
	emitting = true
	finished.connect(queue_free)
