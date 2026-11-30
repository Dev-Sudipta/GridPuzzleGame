class_name ColorSchemeLibrary
extends Reference



static func all() -> Array:
	return [
		_make("Blue / Dark Blue", Color("a9cbff"), Color("4a6fb8"), Color("1f2b47")),
		_make("Peach / Rose", Color("ffd2b8"), Color("d86a8a"), Color("2d2438")),
		_make("Mint / Teal", Color("c9f2e0"), Color("3f9e8a"), Color("1c2f30")),
		_make("White / Slate", Color("eef1f6"), Color("5f6a80"), Color("2b2f3a")),
	]

static func _make(name: String, off: Color, on: Color, bg: Color) -> ColorScheme:
	var s := ColorScheme.new()
	s.display_name = name
	s.color_off = off
	s.color_on = on
	s.background = bg
	return s
