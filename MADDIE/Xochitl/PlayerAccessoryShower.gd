extends BoneAttachment3D

@export var AccessoryItemName : String

func _ready() -> void:
	UnlimitedRulebook.EquippedAccesoriesChanged.connect(CheckVisiblity)

func CheckVisiblity():
	if(AccessoryItemName in UnlimitedRulebook.PlayerAccesories):
		visible = true
	else:
		visible = false
