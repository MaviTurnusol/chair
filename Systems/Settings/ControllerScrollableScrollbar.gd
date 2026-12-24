extends ScrollContainer

const INPUT_ACTION_SCROLL_UP: String = "ui_page_up";
const INPUT_ACTION_SCROLL_DOWN: String = "ui_page_down";

var scroll_speed: float = 500.0 # pixels to scroll per second


func _process(delta: float) -> void:
	if not is_visible_in_tree:
		return
	var scroll_value: float = clamp(Input.get_axis(INPUT_ACTION_SCROLL_UP, INPUT_ACTION_SCROLL_DOWN) * scroll_speed, -scroll_speed, scroll_speed) * delta
	set_deferred("scroll_vertical", scroll_vertical + int(scroll_value))
