class_name ReactionTable
extends Resource
## Danh sách phản ứng nguyên tố. DamageCalculator đọc từ data/combat/reactions.tres

@export var reactions: Array[ReactionData] = []


## Phản ứng đầu tiên khớp nguyên tố [param element] với hiệu ứng mục tiêu đang có.
func find(element: StringName, status: StatusComponent) -> ReactionData:
	if status == null:
		return null
	for reaction in reactions:
		if StringName(reaction.trigger_element) == element and status.has_status(reaction.required_status):
			return reaction
	return null
