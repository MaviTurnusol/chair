extends State

func Start():
	UnlimitedRulebook.player.stamina_component.regenerate_stamina = false
	
func PhysicsProcess(delta):
	stateOwner.velocity.x = lerp(stateOwner.velocity.x, stateOwner.dir*stateOwner.speed*1.6, 0.1)
	stateOwner.anima.play(animName)
	stateOwner.move_and_slide()
	if UnlimitedRulebook.Stamenough():
		UnlimitedRulebook.player.stamina_component.stamina -= 20.0 * delta
	else:
		UnlimitedRulebook.player.stamina_component.stamina -= 20.0
		machine.change_state_to("idle")

#func End():
	#UnlimitedRulebook.player.stamina_component.regenerate_stamina = true
