extends RichTextLabel

@export var Delay : float
@export var TimeBetweenCharacters : float

func _ready() -> void:
	visible_characters = 0
	await get_tree().create_timer(Delay).timeout
	TypeCharacter()

func TypeCharacter():
	visible_characters += 1
	if(visible_characters<text.length()):
		get_tree().create_timer(TimeBetweenCharacters).timeout.connect(TypeCharacter)
