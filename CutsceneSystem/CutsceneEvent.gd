@abstract
extends Resource
class_name CutsceneEvent

signal EventFinished

var CutsceneSystemReference : Node

@abstract
func DoAction()

func Finish():
	await CutsceneSystemReference.get_tree().process_frame
	EventFinished.emit()

#func 
