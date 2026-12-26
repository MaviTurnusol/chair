extends Node

func UnloadAllButI():
	await get_tree().process_frame
	SceneManager.UnloadAllButCurrentScene()
