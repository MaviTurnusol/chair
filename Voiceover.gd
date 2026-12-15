extends Node

var VoiceoverEnabled : bool = true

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
			#print(path+subdir+file)
			if(file.ends_with(".import")):
				file = file.replace(".import",'')
				
				var lod = ResourceLoader.load(path+subdir+file)
				if(lod is AudioStream):
					res_loads.append(path+subdir+file)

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
