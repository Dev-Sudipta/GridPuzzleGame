class_name ColorSchemeLibrary
extends Reference



static func all() -> Array:
	return [
		_make("Blue", Color("8ACFF8"), Color("3987ff"), Color("425B9A")),
		_make("Pink", Color("F7ADAD"), Color("F29191"), Color("BD5579")),
		_make("Green", Color("a7f3d0"), Color("10b981"), Color("186049")),
		_make("Lavender", Color("e0c7ff"), Color("9254ff"), Color("500071")),
	]

static func _make(name: String, off: Color, on: Color, bg: Color) -> ColorScheme:
	var s := ColorScheme.new()
	s.display_name = name
	s.color_off = off
	s.color_on = on
	s.background = bg
	return s
