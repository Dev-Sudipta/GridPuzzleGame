extends Control


var _schemes: Array = ColorSchemeLibrary.all()

onready var _background: ColorRect = $Background
onready var _size_option: OptionButton = $Center/Column/SizeOption
onready var _scheme_option: OptionButton = $Center/Column/SchemeOption
onready var _start_button: Button = $Center/Column/StartButton
onready var _quit_button: Button = $Center/Column/QuitButton

func _ready() -> void:
	var config: GameConfig = Session.config

	for size in range(GameConfig.MIN_SIZE, GameConfig.MAX_SIZE + 1):
		_size_option.add_item("%d x %d" % [size, size], size)
	_size_option.select(config.grid_size - GameConfig.MIN_SIZE)

	var selected := 0
	for i in range(_schemes.size()):
		_scheme_option.add_item(_schemes[i].display_name, i)
		if _schemes[i].display_name == config.scheme.display_name:
			selected = i
	_scheme_option.select(selected)

	_background.color = config.scheme.background
	_quit_button.visible = OS.get_name() != "HTML5"

	_size_option.connect("item_selected", self, "_on_size_selected")
	_scheme_option.connect("item_selected", self, "_on_scheme_selected")
	_start_button.connect("pressed", self, "_on_start_pressed")
	_quit_button.connect("pressed", self, "_on_quit_pressed")

func _on_size_selected(index: int) -> void:
	Session.config.grid_size = _size_option.get_item_id(index)
	AudioManager.play_sfx("buttonclick")

func _on_scheme_selected(index: int) -> void:
	Session.config.scheme = _schemes[_scheme_option.get_item_id(index)]
	_background.color = Session.config.scheme.background
	AudioManager.play_sfx("buttonclick")

func _on_start_pressed() -> void:
	SceneManager.go_to(SceneManager.Screen.GAMEPLAY)
	AudioManager.play_sfx("buttonclick")

func _on_quit_pressed() -> void:
	get_tree().quit()
	AudioManager.play_sfx("buttonclick")
