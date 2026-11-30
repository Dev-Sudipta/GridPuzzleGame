class_name GridModel
extends Reference

signal cell_toggled(x, y, state)
signal grid_reset
signal solved

var width: int
var height: int

var _cells := []
var _initial := []
var _pattern: Array
var _rng := RandomNumberGenerator.new()

func _init(w: int, h: int, pattern: Array = TogglePatterns.PLUS) -> void:
	width = w
	height = h
	_pattern = pattern
	_rng.randomize()
	_cells.resize(w * h)
	_fill(0)
	_initial = _cells.duplicate()


func generate() -> void:
	_fill(0)
	while true:
		for y in range(height):
			for x in range(width):
				if _rng.randf() < 0.5:
					_apply_press(x, y, false)
		if not is_solved():
			break
		_fill(0)
	_initial = _cells.duplicate()
	emit_signal("grid_reset")

func press(x: int, y: int) -> bool:
	if not in_bounds(x, y):
		return false
	_apply_press(x, y, true)
	if is_solved():
		emit_signal("solved")
	return true

func reset() -> void:
	_cells = _initial.duplicate()
	emit_signal("grid_reset")

func get_state(x: int, y: int) -> int:
	return _cells[_index(x, y)]

func is_solved() -> bool:
	var first = _cells[0]
	for state in _cells:
		if state != first:
			return false
	return true

func in_bounds(x: int, y: int) -> bool:
	return x >= 0 and y >= 0 and x < width and y < height

func _apply_press(x: int, y: int, notify: bool) -> void:
	for offset in _pattern:
		var cx := x + int(offset.x)
		var cy := y + int(offset.y)
		if not in_bounds(cx, cy):
			continue
		var i := _index(cx, cy)
		_cells[i] = 1 - _cells[i]
		if notify:
			emit_signal("cell_toggled", cx, cy, _cells[i])

func _index(x: int, y: int) -> int:
	return y * width + x

func _fill(value: int) -> void:
	for i in range(_cells.size()):
		_cells[i] = value
