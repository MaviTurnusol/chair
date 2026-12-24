extends Node

@onready var settings_canvas_layer: CanvasLayer = $SettingsCanvasLayer

var IsSettingsActive : bool 

func _ready() -> void:
	HideSettings()

func _input(event: InputEvent) -> void:
	if(event.is_action_pressed("Settings")):
		if(IsSettingsActive):
			HideSettings()
		else:
			ShowSettings()

func ShowSettings():
	settings_canvas_layer.visible = true
	IsSettingsActive = true
	get_tree().paused = true
	if(UnlimitedRulebook.IsControllerConnected):
		get_node("SettingsCanvasLayer/settingscontrol/Volume/VBoxContainer/MasterVolume").grab_focus()

func HideSettings():
	settings_canvas_layer.visible = false
	IsSettingsActive = false
	get_tree().paused = false

func _exit_tree() -> void:
	get_tree().paused = false
