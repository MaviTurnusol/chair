extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	$camTarget.global_position = UnlimitedRulebook.player.global_position + Vector2(0, -140)
	if UnlimitedRulebook.cam.target != $camTarget:
		UnlimitedRulebook.cam.target = $camTarget
	pass
