extends Node
@onready var dialogue_balloon: DialogueManagerExampleBalloon = $".."

func _input(event: InputEvent) -> void:
	if(UnlimitedRulebook.IsControllerConnected):
		if(event.is_action_pressed("Click") || event.is_action_pressed("ui_accept")):
			dialogue_balloon.next(dialogue_balloon.dialogue_line.next_id)
			print("AYE")
