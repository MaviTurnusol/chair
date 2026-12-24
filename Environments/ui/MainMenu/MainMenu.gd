extends Node2D

@onready var START_BUTTON: Button = $CanvasLayer/Control/StartButton
@export var NextScene : Room
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	START_BUTTON.pressed.connect(StartGame)
	if(UnlimitedRulebook.IsControllerConnected):
		START_BUTTON.grab_focus()
	#Input.start_joy_vibration(0,1,1,0)

func StartGame():
	get_tree().change_scene_to_packed(NextScene.Scene)
