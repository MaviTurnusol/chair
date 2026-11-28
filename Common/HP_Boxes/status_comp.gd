extends Node
class_name  StatusComp

@export var father : Node

var Statuses : Array[StatusEffect]

func GetStatusesOfType(Type:Variant):
	var collection : Array
	for status in Statuses:
		if(typeof(status) == typeof(Type)):
			collection.append(status)
	return collection

func AddStatus(NewStatus : StatusEffect):
	Statuses.append(NewStatus)
	NewStatus.OnEnd.connect(RemoveStatus)
	NewStatus.Create(self)

func RemoveStatus(targetStatus : StatusEffect):
	Statuses.erase(targetStatus)
