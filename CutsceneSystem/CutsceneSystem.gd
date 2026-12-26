extends Node
class_name CutsceneSystem
@export var CutsceneEventSequence : Array[CutsceneEvent]
var CurrentIndex : int = 0

func _enter_tree() -> void: 
	for i in CutsceneEventSequence:
		i.CutsceneSystemReference = self

func StartCutscene():
	UnlimitedRulebook.Cutscene_Next_Signal.connect(NextEvent)
	NextEvent()

func NextEvent():
	if(CutsceneEventSequence.size()-1<CurrentIndex):
		UnlimitedRulebook.Cutscene_Next_Signal.disconnect(NextEvent)
		return
	CutsceneEventSequence[CurrentIndex].DoAction()
	await CutsceneEventSequence[CurrentIndex].EventFinished
	CurrentIndex += 1
	NextEvent()
