extends Resource
class_name AudioTrack

@export var Layers : Array[AudioStream]
var AudioPlayers : Array[AudioStreamPlayer]
var AudioFX : Array[AudioEffect]

@export var VolumeDB : float = 0:
	set(NewVolume):
		VolumeDB = NewVolume
		for AP in AudioPlayers:
			AP.volume_db = VolumeDB

var MyDeck : AudioSystem.Deck
var MyDeckIndex : int

func Create() -> void:
	for AS in Layers:
		var newAudioPlayer : AudioStreamPlayer = AudioStreamPlayer.new()
		AudioPlayers.append(newAudioPlayer)
		newAudioPlayer.stream = AS
		AudioSystem.add_child(newAudioPlayer)
		newAudioPlayer.volume_db = VolumeDB

func SetDeck(whichDeck : AudioSystem.Deck):
	MyDeck = whichDeck
	for AP in AudioPlayers:
		match MyDeck:
			AudioSystem.Deck.DeckA:
				MyDeckIndex = AudioSystem.DeckAIndex
			AudioSystem.Deck.DeckB:
				MyDeckIndex = AudioSystem.DeckBIndex
		AP.bus = AudioServer.get_bus_name(MyDeckIndex)
	print(MyDeck)

func PlayTrack(FromWhere : float=0,WhichLayers : Array[int]=[-1]):
	if(WhichLayers == [-1]):
		for idx in range(0,AudioPlayers.size()-1):
			WhichLayers.append(idx)
	for layer in WhichLayers:
		AudioPlayers[layer].play(FromWhere)

func SetLayers(WhichLayers : Array[int]=[-1],fadeouttime : float = 1, fadeintime : float = 1):
	var getpos : float = InferPlaybackPosition()

	for layer in WhichLayers:
		AddLayerToPlaying(layer,true,fadeintime)
		for idx in range(0,AudioPlayers.size()-1):
			if(!idx in WhichLayers):
				RemoveLayerFromPlaying(idx,true,fadeouttime)


func AddLayerToPlaying(_layer : int,DoFade:bool = true,timetofade : float =1):
	AudioPlayers[_layer].play(InferPlaybackPosition())
	print("Track " + str(_layer) + " Added")
	if(DoFade):
		var ref = AudioPlayers[_layer]
		ref.volume_db = -48
		var FadeIn : Tween = AudioSystem.create_tween()
		FadeIn.tween_property(ref,"volume_db",0,timetofade)

func RemoveLayerFromPlaying(_layer : int,DoFade:bool = true,timetofade : float =1):
	print("Track " + str(_layer) + " Removed")
	if(DoFade):
		var ref = AudioPlayers[_layer]
		ref.volume_db = 0
		var FadeIn : Tween = AudioSystem.create_tween()
		FadeIn.tween_property(ref,"volume_db",-48,timetofade)
		FadeIn.finished.connect(ref.stop)
	else:
		AudioPlayers[_layer].stop()

func InferPlaybackPosition() -> float:
	for AP in AudioPlayers:
		if(AP.playing):
			return AP.get_playback_position()
	return 0

func AddEffect(NewEffect : AudioEffect):
	AudioFX.append(NewEffect)
	pass

func Destroy():
	for AP in AudioPlayers:
		if(is_instance_valid(AP)):
			AP.queue_free()
	ClearAudioFX()

func ClearAudioFX():
	for fxidx in range(AudioServer.get_bus_effect_count(MyDeckIndex)):
		AudioServer.remove_bus_effect(MyDeckIndex,0)
