extends Node

func _ready() -> void:
	await get_tree().process_frame
	await get_tree().process_frame
	await get_tree().process_frame
	if(UnlimitedRulebook.cam):
		UnlimitedRulebook.cam.current_target = Vector2(0,0)
