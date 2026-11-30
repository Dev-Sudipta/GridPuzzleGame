extends CanvasLayer


const FADE_TIME := 0.25

onready var _fade: ColorRect = $Fade
onready var _tween: Tween = $Tween


func _ready() -> void:
	_fade.color = Session.config.scheme.background
	_fade.modulate.a = 1.0   
	fade_in()


func fade_out() -> void:
	_fade.color = Session.config.scheme.background
	_fade.mouse_filter = Control.MOUSE_FILTER_STOP  
	_fade_to(1.0)
	yield(_tween, "tween_all_completed")


func fade_in() -> void:
	_fade_to(0.0)
	yield(_tween, "tween_all_completed")
	_fade.mouse_filter = Control.MOUSE_FILTER_IGNORE


func _fade_to(alpha: float) -> void:
	_tween.stop_all()
	_tween.interpolate_property(_fade, "modulate:a", _fade.modulate.a, alpha, FADE_TIME, Tween.TRANS_SINE, Tween.EASE_IN_OUT)
	_tween.start()
