extends Node

var Skills : Array[PlayerSkill]

class PlayerSkill:
	var Unlocked : bool = false
	var Unlockable : bool = false
	var PreRequisiteSkills : Array[String]
	
