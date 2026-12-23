extends Control
@onready var label: Label = $Label

var interactkey : String
func _process(delta: float) -> void:
	if(UnlimitedRulebook.player.actionable_finder.actionablesinarea):
		label.visible = true
		interactkey = GetActionKey()
		if(UnlimitedRulebook.player.actionable_finder.actionablesinarea.size()>1):
			label.text = interactkey + " to open action menu"
		else:
			if(UnlimitedRulebook.player.actionable_finder.actionablesinarea[0].get("Prompt_Text")):
				label.text = interactkey +" to " + UnlimitedRulebook.player.actionable_finder.actionablesinarea[0].get("Prompt_Text")
			else:
				label.text = interactkey + " to interact"
	else:
		label.visible = false
		pass

func GetActionKey():
	var inputmap = InputMap
	var input_events : Array[InputEvent] = inputmap.action_get_events("interact")
	var keyname : String
	for event in input_events:
		if(event is InputEventKey):
			keyname = OS.get_keycode_string(event.physical_keycode)
			var actionkey : String = keyname
			return actionkey
		if(event is InputEventJoypadButton):
			return UnlimitedRulebook.SurfaceButtonNames[event.button_index]

		return "ur weird custom control"
			
