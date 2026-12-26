extends Node

func _ready() -> void:
	if(UnlimitedRulebook.cam):
		UnlimitedRulebook.cam.current_target = Vector2(0,0)
