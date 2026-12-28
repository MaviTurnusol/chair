extends Node

class_name State

var stateOwner
var machine

@export var animName = ""
@export var animOnStart = true
@export var endWithAnim = false

@export var cantTransitionFrom : PackedStringArray
@export var cantTransitionTo : PackedStringArray
@export var canOnlyTransitionTo : PackedStringArray

@export var staminaCost = 0.0
@export var staminaDrain = false
@export var staminaCooldown = 0.0
@export var regenStaminaOnEnd = false
@export var regenStaminaOnStart = false

func SuperStart():
	if stateOwner:
		if stateOwner.has_node("StaminaComponent2"):
			if staminaCost != 0.0:
				if staminaDrain == false:
					stateOwner.stamina_component.reduce_stamina(staminaCost, staminaCooldown)
				if regenStaminaOnStart:
					stateOwner.stamina_component.regenerate_stamina = true
	if animOnStart:
		if stateOwner:
			if is_instance_valid(stateOwner.anima):
				stateOwner.anima.play(animName)
				#print("i played animation: " + stateOwner.anima.animation)
				if !endWithAnim:
					return
	if endWithAnim:
		if stateOwner:
			if is_instance_valid(stateOwner.anima):
				if !stateOwner.anima.animation_finished.is_connected(AnimSuperEnd):
					stateOwner.anima.animation_finished.connect(AnimSuperEnd)
					#print("endanim connected: " + stateOwner.anima.animation)
				return
	await get_tree().process_frame
	SuperStart()
	return

func Start():
	pass

func End():
	pass

func AnimSuperEnd():
	if stateOwner:
		if is_instance_valid(stateOwner.anima):
			if stateOwner.anima.animation == animName:
				if stateOwner.anima.visible:
					machine.change_state_to(machine.initialState.name.to_lower())
				
func SuperEnd():
	if regenStaminaOnEnd:
		stateOwner.stamina_component.regenerate_stamina = true
		
func Process(delta):
	pass

func PhysicsProcess(delta):
	pass
