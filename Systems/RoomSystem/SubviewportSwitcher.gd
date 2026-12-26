@icon("uid://4uvvr76misin")
extends SubViewportContainer

var LoadedScenes : Array[RoomParent]

@export var plyr : Player
@export var camer : Camera2D

@export var StartingLoadedRoom : String

func GetActiveScene():
	#return get_child(0)
	return LoadedScenes[0]

func _ready() -> void:
	SceneManager.entityswitchscene.connect(EntitySwitchScene)
	
	SceneManager.switchscene.connect(SwitchToScene)
	SceneManager.unloadallbutcurrentscene.connect(UnloadAllButCurrent)
	SaveManager.SetValueFromSave("StartingLoadedRoom","CurrentRoom",self)
	LoadScene(StartingLoadedRoom)
	
	if(SceneManager.RoomDict[StartingLoadedRoom].BringPlayer):
		plyr.visible = true
		plyr.set_process(true)
		plyr.set_physics_process(true)
	else:
		plyr.visible = false
		plyr.set_process(false)
		plyr.set_physics_process(false)
		camer.disabled = true
	
	await get_tree().process_frame
	SetActiveScene()
	#LoadScene("Hook Lab")
	#LoadScene("Nana Boss Fight")
	#LoadScene("Bus Travel")

func SwitchToScene(WhatScene :String):
	var isLoaded:bool=false
	var sceneref : RoomParent
	#check if its loaded
	for sce in LoadedScenes:
		if(sce.room.Name==WhatScene):
			isLoaded = true
			sceneref = sce
			break
	#if its not loaded then load it
	if(!isLoaded):
		LoadScene(WhatScene)
		isLoaded = true
		for sce in LoadedScenes:
			if(sce.room.Name==WhatScene):
				sceneref = sce
				break
	
	#Switch The Running Scene to awiag
	UnlimitedRulebook.currentScene = sceneref
	var ActiveSceneSceneName : String = sceneref.room.Name
	
	if(SceneManager.RoomDict[ActiveSceneSceneName].BringPlayer):
		plyr.reparent(sceneref)
		camer.reparent(sceneref)
		plyr.visible = true
		camer.enabled = true
		plyr.set_process(true)
		plyr.set_physics_process(true)
	else:
		plyr.reparent(get_tree().root)
		camer.reparent(get_tree().root)
		plyr.visible = false
		plyr.set_process(false)
		plyr.set_physics_process(false)
		camer.disabled = false
	move_child(sceneref,-1)

func RegetAllChildren():
	LoadedScenes.clear()
	for c in get_children():
		if(c is RoomParent):
			LoadedScenes.append(c)
	

func  _input(event: InputEvent) -> void:
	if(event.is_action_pressed("switchscene")):
		RegetAllChildren()
		SetActiveScene()

func SetActiveScene():
	UnlimitedRulebook.currentScene = LoadedScenes[0]
	var ActiveSceneSceneName : String = LoadedScenes[0].room.Name
	
	if(SceneManager.RoomDict[ActiveSceneSceneName].BringPlayer):
		plyr.reparent(LoadedScenes[0])
		camer.reparent(LoadedScenes[0])
		camer.enabled = true
		plyr.set_process(true)
		plyr.set_physics_process(true)
		plyr.visible = true
	else:
		plyr.visible = false
		plyr.set_process(false)
		plyr.set_physics_process(false)
		camer.enabled = false
	move_child(LoadedScenes[0],-1)

func LoadScene(SceneName : String):
	var NewRoom : RoomParent = RoomParent.new()
	NewRoom.room = SceneManager.RoomDict[SceneName]
	add_child(NewRoom)
	RegetAllChildren()

func UnloadAllButCurrent():
	for sce in LoadedScenes.duplicate():
		if(sce!=UnlimitedRulebook.currentScene):
			var keepref = sce
			LoadedScenes.erase(sce)
			keepref.queue_free()
	pass

func EntitySwitchScene(whatscene : String,entity : Node2D):
	var isLoaded:bool=false
	var sceneref : RoomParent
	#check if its loaded
	for sce in LoadedScenes:
		if(sce.room.Name==whatscene):
			isLoaded = true
			sceneref = sce
			break
	#if its not loaded then load it
	if(!isLoaded):
		LoadScene(whatscene)
		isLoaded = true
		for sce in LoadedScenes:
			if(sce.room.Name==whatscene):
				sceneref = sce
				break
		move_child(get_child(-1),0)
	entity.reparent(sceneref.get_child(0))
	entity.CurrentScene = sceneref.room.Name
	entity.owner = sceneref.get_child(0)
