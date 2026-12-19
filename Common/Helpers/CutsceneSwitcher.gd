extends Node

@export var TargetSceneName : String
@export var DoorIdentifier : String 
@export var transitionData : TransitionData
@export var DoSetPositionAtNewScene : bool = false
@export var waittime : float = 5
@export var ChangeAfterWaitTime : bool = true
func _ready() -> void:
	if(transitionData):
		transitionData = transitionData.duplicate()
		transitionData.DoSetPosition = DoSetPositionAtNewScene
	if(ChangeAfterWaitTime):
		await get_tree().create_timer(waittime).timeout
		Switch()

func Switch():
	if(transitionData == null):
		if(DoSetPositionAtNewScene):
			SceneManager.SwitchSceneAndPosition(TargetSceneName,DoorIdentifier)
		else:
			SceneManager.SwitchScene(TargetSceneName)
	else:
		SceneManager.PassTransition(transitionData,TargetSceneName,DoorIdentifier)
