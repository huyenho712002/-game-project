class_name SkillBonus
extends Resource
## Tăng sức mạnh cho MỘT kỹ năng (thẻ nâng cấp kỹ năng). Chọn nhiều lần thì cộng dồn.
## SkillCasterComponent.add_skill_bonus() cộng vào; áp khi tạo SkillContext.

## +% sát thương: 0.15 = +15%.
@export var damage_percent := 0.0
## +% kích thước (hình + vùng trúng): 0.25 = to hơn 25%.
@export var size_percent := 0.0
## +% tầm bay / tầm lướt: 0.25 = xa hơn 25%.
@export var reach_percent := 0.0
