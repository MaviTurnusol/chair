extends Node
class_name StaminaCompMav

@export var guyyy : Node
@export var max_stamina := 100.0
var stamina := 0.0 : set = set_stamina
var displayed_stamina := 0.0
var regen_per_second := 33.0
var regenerate_stamina = true

func set_stamina(value):
	if value >= max_stamina:
		value = max_stamina
	stamina = value
	if stamina >= 0:
		displayed_stamina = stamina
	else:
		displayed_stamina = 0.0

func _ready() -> void:
	stamina = max_stamina
	print(stamina)


func _process(delta: float) -> void:
	if regenerate_stamina:
		stamina += regen_per_second * delta

	if UnlimitedRulebook.stamina_bar:
		if is_instance_valid(UnlimitedRulebook.stamina_bar):
			UnlimitedRulebook.stamina_bar.value = displayed_stamina

func reduce_stamina(value : float, cooldown : float):
	stamina -= value
	if cooldown > 0.0:
		$regenCooldown.start(cooldown)
		regenerate_stamina = false
	elif cooldown == -1.0:
		regenerate_stamina = false
	pass


func _on_regen_cooldown_timeout() -> void:
	regenerate_stamina = true
