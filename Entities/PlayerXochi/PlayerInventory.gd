extends Node
@onready var player_inventory_displayer: InventoryHud = $PlayerInventoryDisplayer
@onready var inventorycontrol: Control = $PlayerInventoryDisplayer/Control/Inventory
@onready var anim_player := $PlayerInventoryDisplayer/AnimationPlayer
var ToggleTween : Tween

signal ShowInventorySignal
signal HideInventorySignal

func ShowInventory():
	if(ToggleTween):
		ToggleTween.kill()
	
	ShowInventorySignal.emit()
	Cursor.Controller_UI_Cursor = true
	if(TimeTween):
		TimeTween.kill()
	TimeTween = get_tree().create_tween()
	TimeTween.tween_interval(0.75)
	TimeTween.tween_property(Engine,"time_scale",0.15,0.5)
	
	ToggleTween = get_tree().create_tween()
	player_inventory_displayer.visible = true
	IsActive = true
	UnlimitedRulebook.inventory_activated.emit(true)
	anim_player.play("appear")
	#await get_tree().create_timer(0.3).timeout
	ToggleTween.tween_property(inventorycontrol,"scale",Vector2(1.0, 0.0),0.3)
	ToggleTween.tween_property(inventorycontrol,"scale",Vector2.ONE,0.3)
	
	AudioSystem.AddPauseAudioFX()
	
	Cursor.cursor_mode = Cursor.MODES.DEFAULT

var TimeTween : Tween

func HideInventory():
	if(ToggleTween):
		ToggleTween.kill()
	
	HideInventorySignal.emit()
	
	Cursor.Controller_UI_Cursor = false
	
	if(TimeTween):
		TimeTween.kill()
	TimeTween = get_tree().create_tween()
	TimeTween.tween_property(Engine,"time_scale",1,0.25)
	
	Engine.time_scale = 1
	
	ToggleTween = get_tree().create_tween()
	anim_player.play_backwards("appear")
	ToggleTween.tween_property(inventorycontrol,"scale",Vector2(1.0, 0.0),0.3)
	ToggleTween.tween_property(inventorycontrol,"scale",Vector2(0.0, 0.0),0.3)
	ToggleTween.tween_property(player_inventory_displayer,"visible",false,0)
	IsActive = false
	UnlimitedRulebook.inventory_activated.emit(false)
	
	AudioSystem.TweenOutPauseAudioFX()
	
	Cursor.cursor_mode = Cursor.MODES.ATTACK_DEF

var IsActive : bool

func ToggleInventory():
	if(IsActive):
		HideInventory()
	else:
		ShowInventory()

func _ready() -> void:
	IsActive = player_inventory_displayer.visible
	baseBGCol = Background.modulate
	ShowInventorySignal.connect(FadeBGIn)
	HideInventorySignal.connect(FadeBGOut)
	
	ShowInventorySignal.connect(TweenHandHeldSlotsIn)
	HideInventorySignal.connect(TweenHandHeldSlotsOut)
	
	ShowInventorySignal.connect(TweenXochi3DIn)
	HideInventorySignal.connect(TweenXochi3DOut)
	
	HideInventory()

func _exit_tree() -> void:
	Engine.time_scale = 1

func SetPositionForLocker():
	pass

@export var Background : Control
var BGFadeTween : Tween
var baseBGCol : Color
func FadeBGIn():
	if(BGFadeTween):
		BGFadeTween.kill()
	BGFadeTween = get_tree().create_tween()
	BGFadeTween.tween_property(Background,"modulate",baseBGCol,0.5)

func FadeBGOut():
	if(BGFadeTween):
		BGFadeTween.kill()
	BGFadeTween = get_tree().create_tween()
	BGFadeTween.tween_property(Background,"modulate",Color.TRANSPARENT,0.3)

@export var HandheldSlotsToTween : Array[HandHeldItemSlot]
@export var HandheldSlotTargetLine : Marker2D
var HandHeldSlotTween : Tween
func TweenHandHeldSlotsIn():
	if(HandHeldSlotTween):
		HandHeldSlotTween.kill()
	HandHeldSlotTween = get_tree().create_tween()
	HandHeldSlotTween.set_parallel()
	HandHeldSlotTween.set_ease(Tween.EASE_OUT)
	HandHeldSlotTween.set_trans(Tween.TRANS_SPRING)
	var duradd : float = 0.5
	for i in HandheldSlotsToTween:
		#duradd += randf_range(-0.15,0.15)
		HandHeldSlotTween.tween_property(i,"position:y",HandheldSlotTargetLine.position.y,duradd)

const HandheldSlotOffscreenOffset = 312
func TweenHandHeldSlotsOut():
	if(HandHeldSlotTween):
		HandHeldSlotTween.kill()
	HandHeldSlotTween = get_tree().create_tween()
	HandHeldSlotTween.set_parallel()
	HandHeldSlotTween.set_ease(Tween.EASE_IN)
	HandHeldSlotTween.set_trans(Tween.TRANS_SINE)
	var duradd : float = 0.15 
	for i in HandheldSlotsToTween:
		#duradd +=  randf_range(-0.1,0.15)
		HandHeldSlotTween.tween_property(i,"position:y",HandheldSlotTargetLine.position.y+HandheldSlotOffscreenOffset,duradd)

@export var Xochi3DControl : Control
var Xochi3DTween : Tween
func TweenXochi3DIn():
	if(Xochi3DTween):
		Xochi3DTween.kill()
	Xochi3DTween = get_tree().create_tween()
	Xochi3DTween.set_ease(Tween.EASE_OUT)
	Xochi3DTween.set_trans(Tween.TRANS_SPRING)
	Xochi3DTween.tween_property(Xochi3DControl,"scale",Vector2(1.25,1.25),0.5)

func TweenXochi3DOut():
	if(Xochi3DTween):
		Xochi3DTween.kill()
	Xochi3DTween = get_tree().create_tween()
	Xochi3DTween.set_parallel()
	Xochi3DTween.set_ease(Tween.EASE_IN)
	Xochi3DTween.set_trans(Tween.TRANS_SINE)
	Xochi3DTween.tween_property(Xochi3DControl,"scale",Vector2.ZERO,0.3)
