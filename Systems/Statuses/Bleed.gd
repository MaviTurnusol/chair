extends StatusEffect
class_name SE_Bleed

@export var DamageAmountPerTick : float

func Start():
	pass

func Process():
	if((is_instance_valid(StatusCompRef))):
		if(StatusCompRef.father):
			if(StatusCompRef.father.has_node("HealthComp")):
				StatusCompRef.father.get_node("HealthComp").damage(DamageAmountPerTick)

func End():
	pass
