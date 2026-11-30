extends Node


enum Screen { MENU, GAMEPLAY, RESULT }

const _PATHS := {
	Screen.MENU: "res://scenes/menu.tscn",
	Screen.GAMEPLAY: "res://scenes/gameplay.tscn",
	Screen.RESULT: "res://scenes/result.tscn",
}

var _is_changing := false


func go_to(screen: int) -> void:
	if _is_changing:
		return
	_is_changing = true

	yield(Transition.fade_out(), "completed")
	var err := get_tree().change_scene(_PATHS[screen])
	if err != OK:
		push_error("SceneManager: could not load %s (error %d)" % [_PATHS[screen], err])
	yield(get_tree(), "idle_frame")  
	yield(get_tree(), "idle_frame")
	yield(Transition.fade_in(), "completed")

	_is_changing = false
