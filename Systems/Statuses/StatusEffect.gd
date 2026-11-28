@abstract
extends Resource
class_name  StatusEffect

var StatusCompRef : StatusComp
#@export var EffectName : String

@export var MaxStacks : int = 1
@export var RefreshOnApplication : bool = false
@export var UnwindStacks : bool = false

@export var TicksPerSecond : float = 1
@export var Duration : float = 3

signal OnEnd(SelfInstance : StatusEffect)

var TimeLeft : float

func Create(CompRef : StatusComp) -> void:
	StatusCompRef = CompRef
	if(StatusCompRef.GetStatusesOfType(typeof(self)).size()>=MaxStacks):
		StatusCompRef.RemoveStatus(self)
		return
	
	Start()
	
	if(RefreshOnApplication):
		for status : StatusEffect in StatusCompRef.GetStatusesOfType(typeof(self)):
			status.Refresh()
	
	Refresh()
	Tick()

@abstract
func Start()
@abstract
func Process()
@abstract 
func End()

func Refresh():
	TimeLeft = Duration

func Tick():
	Process()
	TimeLeft -= 1.0/TicksPerSecond
	if(CheckActive()):
		UnlimitedRulebook.get_tree().create_timer(1.0/TicksPerSecond).timeout.connect(Tick)

func CheckActive()->bool:
	if(TimeLeft<=0):
		OnEnd.emit(self)
		if(UnwindStacks):
			for status : StatusEffect in StatusCompRef.GetStatusesOfType(typeof(self)):
				status.Refresh()
		return false
	else:
		return true
