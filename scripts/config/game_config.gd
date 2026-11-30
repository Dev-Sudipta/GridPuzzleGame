class_name GameConfig
extends Resource


const MIN_SIZE := 2
const MAX_SIZE := 8

export var grid_size := 3
export var move_limit := 0          
var scheme: ColorScheme
var toggle_pattern: Array = TogglePatterns.PLUS

func _init() -> void:
	scheme = ColorSchemeLibrary.all()[0]
