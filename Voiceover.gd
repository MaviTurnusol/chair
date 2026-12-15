extends Node

var VoiceoverEnabled : bool = true

## we should make a spreadsheet for this stuffsf
##because preloading stuff is probably bad
const SAM = preload("uid://ihffm2352pmj")
const SAM1 = preload("uid://4cco2b5mg1tt")
const SAM2 = preload("uid://cfrpaw5clp0wn")
const SAM3 = preload("uid://d4evalcbrkxq6")
const SAM4 = preload("uid://dndt37xyko7mc")
const SAM5 = preload("uid://cbgclgvoup5bb")
const SAM6 = preload("uid://bhhao35mw386w")

#Easy name, path
var AudioDict : Dictionary[String,String]

func _ready() -> void:
	GetAllAudioFiles("res://Audio/")
	pass

func GetAllAudioFiles(path:String):
	var res_load_strings = ResourceLoader.list_directory(path)
	var res_loads : Array[String]
	for subdir in res_load_strings:
		if(subdir.ends_with("/")):
			GetAllAudioFiles(subdir)
		
		
		for file in DirAccess.get_files_at(path+subdir):
			if(file.ends_with(".import")):
				continue
			var lod = ResourceLoader.load(path+subdir+file)
			if(lod is AudioStream):
				res_loads.append(path+subdir+file)
				print("Yes")
	if(res_loads):
		AddToAudioDict(res_loads)

func AddToAudioDict(newtoappendpaths : Array[String]):
	for fullpath : String in newtoappendpaths:
		var namsplit = fullpath.split("/")
		var namwithextension = namsplit[namsplit.size()-1]
		var nam = namwithextension.split(".")[0]
		AudioDict[nam] = fullpath

var PlayingLine : AudioStreamPlayer
func Say(lineName : String):
	if(!VoiceoverEnabled):
		return
	Stop()
	var lineAS = GetLine(lineName)
	print(lineAS)
	if(lineAS):
		PlayingLine = AudioStreamPlayer.new()
		add_child(PlayingLine)
		PlayingLine.stream = lineAS
		PlayingLine.bus = "DialogueMaster"
		PlayingLine.play(0)

func GetLine(LineName : String):
	if(AudioDict.has(LineName)):
		return ResourceLoader.load(AudioDict[LineName])
	return null

func Stop():
	for i in get_children():
		i.queue_free()
