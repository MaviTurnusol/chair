extends Control
class_name KeyRebinderParent

const XBOX_BUTTON_LABELS : Array[String]= ["A", "B", "X", "Y", "Back", "Guide", "Start", "Left Stick", "Right Stick", "LB", "RB", "Up", "Down", "Left", "Right", "Share", "Paddle 1", "Paddle 2", "Paddle 3", "Paddle 4"]
const XBOX_ONE_BUTTON_LABELS : Array[String]= ["A", "B", "X", "Y", "View", "Guide", "Menu", "Left Stick", "Right Stick", "LB", "RB", "Up", "Down", "Left", "Right", "Share", "Paddle 1", "Paddle 2", "Paddle 3", "Paddle 4"]
const XBOX_SERIES_BUTTON_LABELS : Array[String]= ["A", "B", "X", "Y", "View", "Guide", "Menu", "Left Stick", "Right Stick", "LB", "RB", "Up", "Down", "Left", "Right", "Share", "Paddle 1", "Paddle 2", "Paddle 3", "Paddle 4"]
const STEAMDECK_BUTTON_LABELS : Array[String]= ["A", "B", "X", "Y", "View", "?", "Options", "Left Stick", "Right Stick", "L1", "R1", "Up", "Down", "Left", "Right", "", "", "", "", ""]
#const SWITCH_BUTTON_LABELS = ["B", "A", "Y", "X", "Minus", "", "Plus", "Left Stick", "Right Stick", "LS", "RS", "Up", "Down", "Left", "Right", "Capture"]
#const SWITCH_EXTENDED_GAMEPAD_BUTTON_LABELS = ["B", "A", "Y", "X", "Minus", "", "Plus", "Left Stick", "Right Stick", "L", "R", "Up", "Down", "Left", "Right", "Capture"]
const PLAYSTATION_3_4_BUTTON_LABELS : Array[String]= ["Cross", "Circle", "Square", "Triangle", "Share", "PS", "Options", "L3", "R3", "L1", "R1", "Up", "Down", "Left", "Right", "Microphone", "", "", "", "", "Touchpad"]
const PLAYSTATION_5_BUTTON_LABELS : Array[String]= ["Cross", "Circle", "Square", "Triangle", "Create", "PS", "Options", "L3", "R3", "L1", "R1", "Up", "Down", "Left", "Right", "Microphone", "", "", "", "", "Touchpad"]
const DEFAULT_BUTTON_LABELS : Array[String] = ["0","1","2","3","4","5","6","7","8","9","10","11","12","13","14","15","16","17","18","19","20","21","22","23","24","25","26","27","28","29","30","31","32"]

func SetControllerButtonNames():
	if(!Input.get_joy_info((0))):
		return
	match Input.get_joy_info(0)["raw_name"]:
		"Xbox One Controller":
			UnlimitedRulebook.SurfaceButtonNames = XBOX_ONE_BUTTON_LABELS
		"XInput Controller":
			UnlimitedRulebook.SurfaceButtonNames = XBOX_BUTTON_LABELS
		"Xbox Series X Controller":
			UnlimitedRulebook.SurfaceButtonNames = XBOX_SERIES_BUTTON_LABELS
		"Controller (Xbox One For Windows)":
			UnlimitedRulebook.SurfaceButtonNames = XBOX_ONE_BUTTON_LABELS
		"Valve Software Steam Deck Controller":
			UnlimitedRulebook.SurfaceButtonNames = STEAMDECK_BUTTON_LABELS
		"DualSense Wireless Controller":
			UnlimitedRulebook.SurfaceButtonNames = PLAYSTATION_5_BUTTON_LABELS
		"PS5 Controller":
			UnlimitedRulebook.SurfaceButtonNames = PLAYSTATION_5_BUTTON_LABELS
		"Wireless Controller":
			UnlimitedRulebook.SurfaceButtonNames = PLAYSTATION_3_4_BUTTON_LABELS
		"Sony Interactive Entertainment Wireless Controller":
			UnlimitedRulebook.SurfaceButtonNames = PLAYSTATION_3_4_BUTTON_LABELS
		"PS4 Controller":
			UnlimitedRulebook.SurfaceButtonNames = PLAYSTATION_3_4_BUTTON_LABELS
		"PLAYSTATION(R)3 Controller":
			UnlimitedRulebook.SurfaceButtonNames = PLAYSTATION_3_4_BUTTON_LABELS
		"Sony PLAYSTATION(R)3 Controller":
			UnlimitedRulebook.SurfaceButtonNames = PLAYSTATION_3_4_BUTTON_LABELS
		_:
			UnlimitedRulebook.SurfaceButtonNames = DEFAULT_BUTTON_LABELS

@onready var keytext: Label = $VBoxContainer/KeyText
var promptstring : String

var IsRebinding : bool = false
@export var rebindstring : String
var CurrentReboundActionName : String = ""
signal KeyReboundSignal

@onready var ControlRebindParent: GridContainer = $VBoxContainer/ScrollContainer/GridContainer
var ControlRebinders : Array[ControlRebinder]
func _ready() -> void:
	promptstring = keytext.text
	for cr in ControlRebindParent.get_children():
		ControlRebinders.append(cr)
	LoadKeybindSettings()
	SetControllerButtonNames()

func _input(event: InputEvent) -> void:
	if(!IsRebinding):
		return
	if(event.is_released()):
		return
	SetActionToNewEvent(CurrentReboundActionName,event)
	IsRebinding = false
	keytext.text = promptstring
	KeyReboundSignal.emit()
	SaveKeybindSettings()

func SetActionToNewEvent(ActionName : String,event : InputEvent):
	InputMap.erase_action(ActionName)
	InputMap.add_action(ActionName)
	InputMap.action_add_event(ActionName,event)
	UnlimitedRulebook.KeybindChanged.emit()
	print(event)
	print(ActionName)
	SaveKeybindSettings()

func SaveKeybindSettings():
	# Create new ConfigFile object.
	var config = SaveManager.GetConfigFile(SaveManager.SettingsConfigFilePath)
	# Store some values.
	for i in ControlRebinders:
		var tKC : String
		
		if(InputMap.action_get_events(i.RebindActionName)[0] is InputEventKey):
			tKC = InputMap.action_get_events(i.RebindActionName)[0].as_text()
			tKC = tKC.split("-",false)[0]
			tKC = tKC.trim_suffix(" ")
		if(InputMap.action_get_events(i.RebindActionName)[0] is InputEventMouseButton):
			var butindex = InputMap.action_get_events(i.RebindActionName)[0].button_index
			tKC = "m"+str(butindex)
		if(InputMap.action_get_events(i.RebindActionName)[0] is InputEventJoypadMotion):
			var gotaction : InputEventJoypadMotion = InputMap.action_get_events(i.RebindActionName)[0]
			#print(gotaction.axis_value)
			var n_axis = gotaction.axis
			
			if(gotaction.axis_value < 0):
				tKC = "JS_"+str(n_axis)+"_left"
			if(gotaction.axis_value > 0):
				tKC = "JS_"+str(n_axis)+"_right"

		if(InputMap.action_get_events(i.RebindActionName)[0] is InputEventJoypadButton):
			var gotaction : InputEventJoypadButton = InputMap.action_get_events(i.RebindActionName)[0]
			tKC = "JP_"+str(gotaction.button_index)
		config.set_value("Keybind", i.RebindActionName, tKC)
	
	# Save it to a file (overwrite if already exists).
	config.save(SaveManager.SettingsConfigFilePath)

func LoadKeybindSettings(PathOverride : String = SaveManager.SettingsConfigFilePath):
	var config = SaveManager.GetConfigFile(PathOverride)
	if(config.has_section("Keybind")):
		for i in ControlRebinders:
			if(config.get_value("Keybind",i.RebindActionName)!=null):
				var KeyString : String = config.get_value("Keybind",i.RebindActionName)
				#print(KeyString)
				if(KeyString.length()!=0):
					if(KeyString[0]=="m"):
						var NewMB : InputEventMouseButton = InputEventMouseButton.new()
						NewMB.button_index = int(KeyString.lstrip("m")) as MouseButton
						SetActionToNewEvent(i.RebindActionName,NewMB)
					elif(KeyString.begins_with("JS")):
						var NewJoypadMotion : InputEventJoypadMotion = InputEventJoypadMotion.new()
						var splitstring = KeyString.split("_")
						NewJoypadMotion.axis = int(splitstring[1])
						if(splitstring[2] == "left"):
							NewJoypadMotion.axis_value = -1
						if(splitstring[2] == "right"):
							NewJoypadMotion.axis_value = 1
						SetActionToNewEvent(i.RebindActionName,NewJoypadMotion)
					elif(KeyString.begins_with("JP")):
						var NewJPButton : InputEventJoypadButton = InputEventJoypadButton.new()
						var splitstring = KeyString.split("_")
						NewJPButton.button_index = int(splitstring[1])
						SetActionToNewEvent(i.RebindActionName,NewJPButton)
					else:
						var NewMKB : InputEventKey = InputEventKey.new()
						NewMKB.physical_keycode = OS.find_keycode_from_string(KeyString)
						#print(NewMKB)
						SetActionToNewEvent(i.RebindActionName,NewMKB)
					
				else:
					print("NO KEYBIND SET")
	KeyReboundSignal.emit()
