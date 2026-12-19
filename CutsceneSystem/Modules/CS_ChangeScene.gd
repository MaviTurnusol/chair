class_name CS_ChangeScene extends CutsceneEvent


@export var TargetSceneName : String
@export var transitionData : TransitionData

@export var DoSetPositionAtNewScene : bool = false
@export var DoorIdentifier : String 

func DoAction():
	UnparentFromScene()
	if(transitionData):
		transitionData = transitionData.duplicate()
		transitionData.DoSetPosition = DoSetPositionAtNewScene
	Switch()
	await SceneManager.switchscene
	await CutsceneSystemReference.get_tree().process_frame
	ReparentToScene()
	Finish()

func Switch():
	if(transitionData == null):
		if(DoSetPositionAtNewScene):
			SceneManager.SwitchSceneAndPosition(TargetSceneName,DoorIdentifier)
		else:
			SceneManager.SwitchScene(TargetSceneName)
	else:
		SceneManager.PassTransition(transitionData,TargetSceneName,DoorIdentifier)

func UnparentFromScene():
	CutsceneSystemReference.reparent(CutsceneSystemReference.get_tree().root)

func ReparentToScene():
	CutsceneSystemReference.reparent(UnlimitedRulebook.currentScene)
