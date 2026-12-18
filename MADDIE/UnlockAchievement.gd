extends Node

@export var AchievementName : String

func UnlockAchievement():
	Achievements.set_achievement(AchievementName)
