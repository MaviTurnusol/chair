class_name CS_CallMethod extends CutsceneEvent

@export var TargetNode : NodePath
@export var MethodName : String
@export var Args : Array
func DoAction():
	if(Args):
		CutsceneSystemReference.get_node(TargetNode).call(MethodName,Args)
	else:
		CutsceneSystemReference.get_node(TargetNode).call(MethodName)
	await CutsceneSystemReference.get_tree().process_frame
	Finish()
