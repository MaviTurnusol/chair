class_name CS_SetMusicLayers extends CutsceneEvent

func DoAction():
	SetTrackLayers()
	Finish()

@export var Layers : Array[int] = [-1]

@export var fadeouttime : float = 1 
@export var fadeintime : float = 1

func SetTrackLayers():
	AudioSystem.GetActiveTrack().SetLayers(Layers,fadeouttime,fadeintime)
