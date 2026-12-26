class_name CS_SetValue extends CutsceneEvent

@export var TargetNode : NodePath
@export var PropertyName : String
@export var Value : Variant
func DoAction():
	CutsceneSystemReference.get_node(TargetNode).set(PropertyName, Value)
	await CutsceneSystemReference.get_tree().process_frame
	Finish()
