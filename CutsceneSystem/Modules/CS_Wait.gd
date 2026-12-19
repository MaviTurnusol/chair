class_name CS_Wait extends CutsceneEvent

@export var WaitTime : float

func DoAction():
	await CutsceneSystemReference.get_tree().create_timer(WaitTime).timeout
	Finish()
