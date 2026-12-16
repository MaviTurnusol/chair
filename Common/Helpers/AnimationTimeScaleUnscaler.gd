extends AnimationPlayer

@export var basespeedscale : float = 1
func _process(delta: float) -> void:
	speed_scale = basespeedscale/Engine.time_scale
