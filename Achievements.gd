extends Node

var achievements: Dictionary[String, bool] = {
	"Hospital_Reached": false,
	"achieve2": false,
	"achieve3": false
	}
var statistics: Dictionary[String, int] = {
	"highscore": 0,
	"health": 0,
	"money": 0
	}

func _ready() -> void:
	initialize_steam()

func initialize_steam() -> void:
	var initialize_response: Dictionary = Steam.steamInitEx()
	print("Did Steam initialize?: %s" % initialize_response)
	if initialize_response['status'] > Steam.STEAM_API_INIT_RESULT_OK:
		print("Failed to initialize Steam: %s" % initialize_response['status'])
		return
	
	load_steam_stats()
	load_steam_achievements()

# Process statistics
func load_steam_stats() -> void:
	for this_stat in statistics.keys():
		var steam_stat: int = Steam.getStatInt(this_stat)

		# The set_statistic function below in the Setting Statistics section
		if statistics[this_stat] > steam_stat:
			print("Stat mismatch; local value is higher (%s), replacing Steam value (%s)" % [statistics[this_stat], steam_stat])
			set_statistic(this_stat, statistics[this_stat])

		elif statistics[this_stat] < steam_stat:
			print("Stat mismatch; local value is lower (%s), replacing with Steam value (%s)" % [statistics[this_stat], steam_stat])
			set_statistic(this_stat, steam_stat)

		else:
			print("Steam stat matches local file: %s" % this_stat)

	print("Steam statistics loaded")


# Process achievements
func load_steam_achievements() -> void:
	for this_achievement in achievements.keys():
		var steam_achievement: Dictionary = Steam.getAchievement(this_achievement)

		# Does the achievement actually exist in the Steamworks back-end?
		if not steam_achievement['ret']:
			print("Steam does not have this achievement, defaulting to local value: %s" % achievements[this_achievement])
			continue

		if achievements[this_achievement] == steam_achievement['achieved']:
			print("Steam achievements match local file, skipping: %s" % this_achievement)
			continue

		set_achievement(this_achievement)

	print("Steam achievements loaded")

func set_achievement(this_achievement: String) -> void:
	if not achievements.has(this_achievement):
		print("This achievement does not exist locally: %s" % this_achievement)
		return
	achievements[this_achievement] = true

	if not Steam.setAchievement(this_achievement):
		print("Failed to set achievement: %s" % this_achievement)
		return

	print("Set acheivement: %s" % this_achievement)
	store_steam_data()

func store_steam_data() -> void:
	if not Steam.storeStats():
		print("Failed to store data on Steam, should be stored locally")
		return
	print("Data successfully sent to Steam")

func set_statistic(this_stat: String, new_value: int = 1) -> void:
	if not statistics.has(this_stat):
		print("This statistic does not exist locally: %s" % this_stat)
		return
	# Set our local version
	statistics[this_stat] += new_value

	# Set Steam's version
	if not Steam.setStatInt(this_stat, new_value):
		print("Failed to set stat %s to: %s" % [this_stat, new_value])
		return

	print("Set statistics %s succesfully: %s" % [this_stat, new_value])
	store_steam_data()

func reset_statistics() -> void:
	print("Resetting all statistics and achievements for local user")
	if not Steam.resetAllStats(true):
		print("Failed to reset statistics and achievements")

func reset_achievement(this_achievement: String) -> void:
	print("Resetting achievement %s" % this_achievement)
	if not Steam.clearAchievement(this_achievement):
		print("Failed to reset achievement: %s" % this_achievement)
