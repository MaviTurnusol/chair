extends Node2D

@export var MinimumExtent : float = 64
@export var MaximumExtent : float = 128
@onready var MinExtentCollisionShape : CollisionShape2D = $SFXZoneArea/MinExtents
@onready var MaxExtentCollisionShape : CollisionShape2D = $SFXZoneArea/MaxExtents
@onready var sfx_zone_area: Area2D = $SFXZoneArea

var playerinzone : bool = false

var VALUE : float = 0

func _ready() -> void:
	UpdateShapes()
	print("AUDIOEFFECTVOLUMEZONE.GD IS BEING A PAIN")
	sfx_zone_area.body_entered.connect(BodyEntered)
	sfx_zone_area.body_exited.connect(BodyExited)

func BodyEntered(which : Node2D):
	if(which == UnlimitedRulebook.player):
		playerinzone = true
		pass
	pass
func BodyExited(which : Node2D):
	if(which == UnlimitedRulebook.player):
		playerinzone = false
		pass
	pass

func _exit_tree() -> void:
	playerinzone = false

func _process(delta: float) -> void:
	if(playerinzone):
		UpdateValue()
		
		#print(VALUE)
	else:
		pass

func UpdateValue():
	if(!playerinzone):
		VALUE = 0
		return
	var pPos = UnlimitedRulebook.player.global_position
	
	var radiusmin = (MinimumExtent/2)
	var radiusmax = (MaximumExtent/2)
	
	#var MINexrect = Rect2(MinExtentCollisionShape.global_position,MinExtentCollisionShape.shape.size)
	if(0>abs((MinExtentCollisionShape.global_position.distance_to(pPos)))-abs(radiusmin)):
		VALUE = 1
	else:
		var ABS = abs((MinExtentCollisionShape.global_position.distance_to(pPos)))-abs(radiusmin)
		VALUE = 1- (ABS/(radiusmax))
		#VALUE = 1	-MinExtentCollisionShape.global_position.distance_to(pPos)/(MaximumExtent-MinimumExtent).length()

func UpdateShapes():
	MinExtentCollisionShape.shape.size = Vector2.ONE* MinimumExtent
	MaxExtentCollisionShape.shape.size = Vector2.ONE* MaximumExtent
	MaxExtentCollisionShape.shape.size.y = MinExtentCollisionShape.shape.size.y
