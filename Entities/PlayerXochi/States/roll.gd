extends State

func Start():
	#if !UnlimitedRulebook.Stamenough():
		#End()
		#if machine.get_previous_state() != machine.get_state():
			#machine.change_state_to(machine.get_previous_state())
		#else:
			#machine.change_state_to("idle")
		#return
	
	#UnlimitedRulebook.player.stamina_component.reduce_stamina(20.0, -1.0)
	
	if Input.is_action_pressed("right"):
		stateOwner.velocity.x = 320
		stateOwner.flip("right")
	elif Input.is_action_pressed("left"):
		stateOwner.velocity.x = -320
		stateOwner.flip("left")
	else:
		stateOwner.velocity.x = stateOwner.dir * 320
	
	stateOwner.set_collisions(false)

func PhysicsProcess(_delta):
	stateOwner.move_and_slide()
	if stateOwner.anima.animation == animName:
		if stateOwner.anima.frame >= 7:
			stateOwner.velocity.x = lerp(stateOwner.velocity.x, 0.0, 0.1)
			stateOwner.set_collisions(true)

func End():
	stateOwner.set_collisions(true)
