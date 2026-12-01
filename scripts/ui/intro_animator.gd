extends Control

export var start_delay := 0.15             
export var step := 0.08                     
export var duration := 0.2
export(Array, String) var skip_names := []  

var _tween := Tween.new()


func _ready() -> void:
	add_child(_tween)
	var index := 0
	for child in get_children():
		if not child is Control or child.name in skip_names:
			continue
		child.modulate.a = 0.0
		child.rect_scale = Vector2(0.92, 0.92)
		child.connect("resized", self, "_update_pivot", [child])
		var delay := start_delay + index * step
		_tween.interpolate_property(child, "modulate:a", 0.0, 1.0, duration, Tween.TRANS_SINE, Tween.EASE_OUT, delay)
		_tween.interpolate_property(child, "rect_scale", Vector2(0.92, 0.92), Vector2.ONE, duration, Tween.TRANS_QUAD, Tween.EASE_OUT, delay)
		index += 1
	_tween.start()


func _update_pivot(child: Control) -> void:
	child.rect_pivot_offset = child.rect_size / 2.0
