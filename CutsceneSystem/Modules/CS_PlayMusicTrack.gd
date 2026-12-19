class_name CS_PlayMusicTrack extends CutsceneEvent


func DoAction():
	PlayTrack()
	Finish()

@export var Track : AudioTrack
@export var FadeTime : float = 3

@export var Layers : Array[int] = [-1]

func PlayTrack():
	if(AudioSystem.GetActiveTrack()==Track):
		return
	
	AudioSystem.LoadTrackIntoDeck(Track,AudioSystem.GetInactiveDeck())
	AudioSystem.CrossfadeDeck(FadeTime)
	AudioSystem.GetActiveTrack().PlayTrack(0,Layers)
	#print(AudioSystem.GetActiveTrack())
