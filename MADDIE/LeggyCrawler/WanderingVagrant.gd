extends Node2D
class_name WanderingVagrant

var States
#var CurrentState : State
#@onready var Anim : AnimatedSprite2D = $Anim
@onready var boss_core: Node2D = $BossCore
@onready var triped_legs: Legger = $TripedLegs
@export var speed : float = 100
@export var legboost : float = 1
var LegPercent : float = 1

#var PathFindingLayer : TileMapLayer
#@onready var enemyPreps : EnemyPreps = owner.get_node("EnemyPreps")
var CurrentScene : String
func _ready() -> void:
	UnlimitedRulebook.livestock.append(boss_core)
	#print(enemyPreps.spider_paths)
	#triped_legs = 
	#triped_legs.PathFindingLayer = enemyPreps.spider_paths
	CurrentScene = owner.get_parent().room.Name
	var rt = get_tree().get_nodes_in_group("RoomTiles")
	for i in rt:
		if(i.owner.get_parent().room.Name == CurrentScene):
			triped_legs.PathFindingLayer = i
			print(i)
			break

var elapsed = 0.0 
func _process(delta: float) -> void:
	elapsed += delta
	if(UnlimitedRulebook.player):
		
		var path = triped_legs.PathFindingLayer.getAStarPath(triped_legs.PathFindingLayer.FreeFlight_ASTAR,boss_core.global_position,UnlimitedRulebook.player.global_position+(Vector2(0,-50)*sin(elapsed)))
		var Target
		if(boss_core.global_position.distance_to(path.get(0))<32):
			if(path.size()>1):
				Target = path.get(1)
			else:
				Target = path.get(0)
		else:
			Target = path.get(0)
		boss_core.global_position = boss_core.global_position.move_toward(Target,(triped_legs.GetPercentOfLegsAttached()*legboost)*speed*delta)
	#move_and_slide()

var KnockedbackAmount = 200
func knockback(attacker:Node2D):
	var PointAtWhichWasKnockedBack = boss_core.position
	var KnockbackTargetPoint = Vector2(boss_core.global_position.x - attacker.global_position.x,0).normalized()
	KnockbackTargetPoint *= KnockedbackAmount
	#CurrentState = States.Stunned
	var KBTween = get_tree().create_tween()
	KBTween.set_ease(Tween.EASE_OUT)
	KBTween.set_trans(Tween.TRANS_SPRING)
	KBTween.tween_property(boss_core,"position",PointAtWhichWasKnockedBack+KnockbackTargetPoint,1)
	#await get_tree().create_timer(StaggerDuration).timeout
	#CurrentState = States.Chasing

func death():
	if UnlimitedRulebook.livestock.has(boss_core):
		UnlimitedRulebook.livestock.erase(boss_core)
		if UnlimitedRulebook.lockedEnemy == boss_core:
			UnlimitedRulebook.UnlockCamera()
			UnlimitedRulebook.lockedEnemy = null
			UnlimitedRulebook.lockedEnemyPosition = Vector2(0, 0)
	queue_free()
