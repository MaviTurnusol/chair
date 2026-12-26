class_name CS_Tween extends CutsceneEvent

@export var TargetNode : NodePath
@export var Property : String
@export var StartingValue : Variant
@export var EndingValue : Variant
@export var Duration : float
@export var AwaitTweenFinish : bool = false
@export var Easing : Tween.EaseType
@export var Transition : Tween.TransitionType
func DoAction():
	if(StartingValue):
		CutsceneSystemReference.get_node(TargetNode).set(Property,StartingValue)
	
	var NewTween : Tween = CutsceneSystemReference.get_tree().create_tween()
	NewTween.set_ease(Easing)
	NewTween.set_trans(Transition)
	NewTween.tween_property(CutsceneSystemReference.get_node(TargetNode),Property,EndingValue,Duration)
	
	if(AwaitTweenFinish):
		await NewTween.finished
	await CutsceneSystemReference.get_tree().process_frame
	Finish()
