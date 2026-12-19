extends Node

@export var ObjectToCall : Node
@export var FunctionName : String

@export var onreadyinstead : bool = false
func _ready() -> void:
	if(onreadyinstead):
		ObjectToCall.call(FunctionName)
		return
	SceneManager.switchscene.connect(OnSwitchScene)
	OnSwitchScene("blank")

func OnSwitchScene(scene : String="blank"):
	await get_tree().process_frame
	if(owner.get_parent()==UnlimitedRulebook.currentScene):
		ObjectToCall.call(FunctionName)
