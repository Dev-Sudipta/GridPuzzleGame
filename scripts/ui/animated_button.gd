extends Button
# Hover / press animation. Attach this script to any Button node.

const HOVER_SCALE := Vector2(1.04, 1.04)
const PRESS_SCALE := Vector2(0.96, 0.96)
const TIME := 0.12

var _tween := Tween.new()


func _ready() -> void:
	add_child(_tween)
	_update_pivot()
	connect("resized", self, "_update_pivot")
	connect("mouse_entered", self, "_on_mouse_entered")
	connect("mouse_exited", self, "_on_mouse_exited")
	connect("button_down", self, "_on_button_down")
	connect("button_up", self, "_on_button_up")


func _update_pivot() -> void:
	rect_pivot_offset = rect_size / 2.0


func _scale_to(target: Vector2) -> void:
	_tween.stop_all()
	_tween.interpolate_property(self, "rect_scale", rect_scale, target, TIME, Tween.TRANS_QUAD, Tween.EASE_OUT)
	_tween.start()


func _on_mouse_entered() -> void:
	_scale_to(HOVER_SCALE)


func _on_mouse_exited() -> void:
	_scale_to(Vector2.ONE)


func _on_button_down() -> void:
	_scale_to(PRESS_SCALE)


func _on_button_up() -> void:
	var mouse_is_over := get_global_rect().has_point(get_global_mouse_position())
	if mouse_is_over and not OS.has_touchscreen_ui_hint():
		_scale_to(HOVER_SCALE)
	else:
		_scale_to(Vector2.ONE)
