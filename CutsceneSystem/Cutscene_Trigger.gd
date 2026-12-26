extends Area2D

@export var CutsceneSystemToStart : CutsceneSystem
@export var DoOnlyOnce : bool = true

var doneAlready : bool = false

func _ready() -> void:
	if(!doneAlready):
		body_entered.connect(BodyEntered)
	else:
		queue_free()

#func OnLoad(property : String):
	#if(doneAlready):
		#body_entered.disconnect(BodyEntered)

func BodyEntered(body : Node2D):
	if(doneAlready):
		return
	if(body is Player):
		StartCutscene()
		#print("AJSDO")

func StartCutscene():
	CutsceneSystemToStart.StartCutscene()
	if(DoOnlyOnce):
		doneAlready = true
	pass
