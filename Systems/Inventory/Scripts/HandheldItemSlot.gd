extends Control
class_name HandHeldItemSlot
var IsHovered : bool

@export var AssocInvHud : InventoryHud
signal HandItemChanged

var iteminslotref : InventoryItem
@onready var texture_rect: TextureRect = $TextureRect

@export var WhatCanHold : CanHoldWhat

enum CanHoldWhat{
	Anything,
	MeleeWeapons,
	RangedWeapons,
	Tools
}

func _ready() -> void:
	mouse_entered.connect(MouseEntered)
	mouse_exited.connect(MouseExited)
	AssocInvHud._InventoryComponent.ItemRemovedFromInventory.connect(Update)

func Update():
	if(!iteminslotref in AssocInvHud._InventoryComponent.OwnInventoryGrid.ItemsInInv):
		iteminslotref = null
		texture_rect.texture = null

func _input(event: InputEvent) -> void:
	if(IsHovered):
		if(event.is_action_released("Click")):
			if(shortiref):
				match WhatCanHold:
					CanHoldWhat.Anything:
						pass
					CanHoldWhat.MeleeWeapons:
						if(!shortiref.ItemAttributes.has(UnlimitedRulebook.ItemAttribute.MeleeWeapon)):
							return
					CanHoldWhat.RangedWeapons:
						if(!shortiref.ItemAttributes.has(UnlimitedRulebook.ItemAttribute.RangedWeapon)):
							return
					CanHoldWhat.Tools:
						if(!shortiref.ItemAttributes.has(UnlimitedRulebook.ItemAttribute.Tool)):
							return
				iteminslotref = shortiref
				print(iteminslotref.ItemName)
				texture_rect.texture = iteminslotref.inventory_tex

var shortiref : InventoryItem
func MouseEntered():
	IsHovered = true
	if(AssocInvHud.GrabbedItemInstance):
		shortiref = AssocInvHud.GrabbedItemInstance.WhatItemAmI
		shortiref.DoDropReturnToLast = true

func MouseExited():
	IsHovered = false
	if(AssocInvHud.GrabbedItemInstance):
		shortiref.DoDropReturnToLast = false
		shortiref = null
