class_name CS_CallMethod extends CutsceneEvent

@export var TargetNode : NodePath
@export var MethodName : String

func DoAction():
	CutsceneSystemReference.get_node(TargetNode).call(MethodName)
	await CutsceneSystemReference.get_tree().process_frame
	Finish()
