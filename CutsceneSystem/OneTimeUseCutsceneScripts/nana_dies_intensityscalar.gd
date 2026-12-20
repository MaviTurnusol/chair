extends Node

@export var HowFuckedLevel : float = 0

@export var SunAnimationPlayer : AnimationPlayer
@export var MoonAnimationPlayer : AnimationPlayer#
@export var SkyAnimationPlayer : AnimationPlayer#
@export var SkyAnimationPlayer2 : AnimationPlayer#
@export var CameraWobblePlayer : AnimationPlayer
@export var CameraTiltPlayer : AnimationPlayer

@export var ActiveCamera : Camera2D

func _process(delta: float) -> void:
	#HowFuckedLevel += delta*0.1
	SunAnimationPlayer.speed_scale = 1*HowFuckedLevel 
	MoonAnimationPlayer.speed_scale = 1*HowFuckedLevel 
	SkyAnimationPlayer.speed_scale = 1*HowFuckedLevel
	SkyAnimationPlayer2.speed_scale = 1*HowFuckedLevel
	
	
	CameraWobblePlayer.speed_scale = 0.25*HowFuckedLevel
	CameraTiltPlayer.speed_scale = 0.25*HowFuckedLevel
	
	ActiveCamera.CameraShakeProfile.intensity = 5 * HowFuckedLevel

func TweenUpIntensity():
	var newtween : Tween = get_tree().create_tween()
	newtween.tween_property(self,"HowFuckedLevel",5,5)
	newtween.tween_property(self,"HowFuckedLevel",20,2)
