class_name ColorScheme
extends Resource

export var display_name := ""
export var color_off := Color.blue
export var color_on := Color.darkblue
export var background := Color.black

func color_for(state: int) -> Color:
	return color_on if state == 1 else color_off
