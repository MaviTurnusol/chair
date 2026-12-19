class_name CS_StartDialogue extends CutsceneEvent

@export var dialogue_resource: DialogueResource
@export var dialogue_start: String = "start"

func DoAction():
	ShowDialogue()

func ShowDialogue():
	DialogueManager.show_dialogue_balloon_scene(load("res://Dialogues/SpeechBubbies/dialogue_balloon.tscn"), dialogue_resource, dialogue_start)
	DialogueManager.dialogue_ended.connect(CleanFinish)

func CleanFinish(WhichDialogue : DialogueResource):
	Finish()
