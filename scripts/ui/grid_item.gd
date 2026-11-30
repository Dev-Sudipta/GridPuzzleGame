extends TextureRect


signal pressed(x, y)

var grid_x := 0
var grid_y := 0

onready var _tween: Tween = $Tween


func _ready() -> void:
	_update_pivot()
	connect("resized", self, "_update_pivot")


func setup(x: int, y: int, color: Color) -> void:
	grid_x = x
	grid_y = y
	self_modulate = color


func set_color(color: Color, animate: bool = true) -> void:
	_tween.remove(self, "self_modulate")
	if animate:
		_tween.interpolate_property(self, "self_modulate", self_modulate, color, 0.2, Tween.TRANS_SINE, Tween.EASE_OUT)
		_tween.start()
	else:
		self_modulate = color



func play_intro(delay: float) -> void:
	rect_scale = Vector2.ZERO
	modulate.a = 0.0
	_tween.interpolate_property(self, "rect_scale", Vector2.ZERO, Vector2.ONE, 0.45, Tween.TRANS_BACK, Tween.EASE_OUT, delay)
	_tween.interpolate_property(self, "modulate:a", 0.0, 1.0, 0.3, Tween.TRANS_SINE, Tween.EASE_OUT, delay)
	_tween.start()


func _pop() -> void:
	_tween.remove(self, "rect_scale")
	_tween.interpolate_property(self, "rect_scale", Vector2(0.9, 0.9), Vector2.ONE, 0.2, Tween.TRANS_BACK, Tween.EASE_OUT)
	_tween.start()


func _update_pivot() -> void:
	rect_pivot_offset = rect_size / 2.0


func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == BUTTON_LEFT:
		accept_event()
		_pop()
		emit_signal("pressed", grid_x, grid_y)
