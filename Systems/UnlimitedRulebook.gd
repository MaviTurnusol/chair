extends Node

var SurfaceButtonNames : Array[String] = ["0","1","2","3","4","5","6","7","8","9","10","11","12","13","14","15","16","17","18","19","20","21","22","23","24","25","26","27","28","29","30","31","32"]
var IsControllerConnected : bool:
	get():
		var connectedjoy0 = Input.get_joy_name(0)
		if(connectedjoy0):
			return true
		else:
			return false
var player : Player
var cam
var the_woke_left = "Blank"
var the_asleep_right = "Blank"
var crossHair #i thought it was spelled crossair mb
var playerWeapon
var currentScene


var livestock = []
var iteratedLivestock = []
var lockedEnemy = null
var lockedEnemyPosition := Vector2(0, 0)

var HoveredInventory : InventoryComponent
var UIGod : Node

signal got_on_the_talking_point
signal hook_ender
signal KeybindChanged
signal inventory_activated

var stamina_bar
var xochitl_exhausted := false

#0: Character Name, 1: Textbox Color
var char_archive = {
	"hatsunemiku": ["Hatsune Miku", "94d0cc"],
	"Xochitl": ["Xochi", "b58dd6"],
	"Nanāhuātzin": ["Nana","FF0000"],
	"Tecciztecatl" : ["Tecciz","00FF00"],
}

var AmmoCounts : Dictionary[AmmoTypes,int]
enum AmmoTypes{
	Small,
	Medium,
	Large,
}
signal BulletDiscard(WhatType:AmmoTypes)
func DiscardBullet(WhatType : AmmoTypes,howmany:int=1):
	for i in range(0,howmany):
		BulletDiscard.emit(WhatType)

enum ItemAttribute{
	Null,
	MeleeWeapon,
	RangedWeapon,
	Ammo,
	Quest,
	Tool,
	Accessory,
}

enum MeleeAnimation{
	Null,
	Stab1,
	Thrust1,
	idk,
	KnifeSlash1,
}
var MeleeAnimationDict : Dictionary[MeleeAnimation,String]={
	MeleeAnimation.Null:"idle",
	MeleeAnimation.Stab1:"stab1",
	MeleeAnimation.Thrust1:"thrust1",
	MeleeAnimation.idk:"thrust1",
	MeleeAnimation.KnifeSlash1:"knifeslash1"
}

var PlayerAccesories : Array[String]
signal EquippedAccesoriesChanged

#####Make this better sometime, these are signals for dialogue events
signal NanaDialogueEndedBossFightStart

var globalitemdictionary : Dictionary[String,String]={ 
	"IceCream": "uid://7a81k12kb5h0", 
	"Yellow": "",} #uid / paths

func GivePlayerItem(whatItemName : String,doDuplicate = true):
	var itemload : InventoryItem = load(globalitemdictionary[whatItemName])
	if(doDuplicate):
		itemload = itemload.duplicate(true)
	player.inventory_component.AddItemToInventory(itemload)

func _ready() -> void:
	#Input.set_custom_mouse_cursor(load("res://Common/CameraCursor/cursor.png"))
	pass

func LockOnEnemy(enemy):
	if !enemy:
		return
	if !is_instance_valid(enemy):
		return
	if !player:
		return
	if !is_instance_valid(player):
		return
	lockedEnemyPosition = enemy.global_position
	
	#if cam:
		#if is_instance_valid(cam):
			#cam.current_target = lockedEnemyPosition
	pass

func UnlockCamera():
	lockedEnemyPosition = Vector2(0, 0)
	if cam:
		if is_instance_valid(cam):
			cam.current_target = Vector2(0, 0)

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("focus"):
		if lockedEnemy == null:
			lockedEnemy = FindClosestEnemy(livestock)
			print(FindClosestEnemy(livestock))
			print(lockedEnemy)
		else:
			if livestock.has(lockedEnemy):
				var newstock = livestock.duplicate()
				newstock.erase(lockedEnemy)
				lockedEnemy = FindClosestEnemy(newstock)
	if Input.is_action_just_pressed("drop_focus"):
		lockedEnemy = null
		UnlockCamera()
	
	if lockedEnemy:
		if is_instance_valid(lockedEnemy):
			LockOnEnemy(lockedEnemy)

func FindClosestEnemy(enemyArray):
	if !player:
		return
	if !is_instance_valid(player):
		return
	
	var closest_enemy = null
	for creature in enemyArray:
		if !creature:
			continue
		if !is_instance_valid(creature):
			continue
		
		if closest_enemy == null:
			closest_enemy = creature
			continue
		
		if creature.global_position.distance_to(player.global_position) < closest_enemy.global_position.distance_to(player.global_position):
			closest_enemy = creature
			continue
	
	return closest_enemy

func Stamenough():
	if !player:
		return false
	if !is_instance_valid(player):
		return false
	if !player.stamina_component:
		return false
	if !is_instance_valid(player.stamina_component):
		return false
	if player.stamina_component.stamina > 0.0:
		return true

func GiveStamina():
	if !player:
		return 0.0
	if !is_instance_valid(player):
		return 0.0
	if !player.stamina_component:
		return 0.0
	if !is_instance_valid(player.stamina_component):
		return 0.0
	return player.stamina_component.stamina

signal Cutscene_Next_Signal
func Cutscene_Next():
	Cutscene_Next_Signal.emit()
	pass
