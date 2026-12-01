extends Control

onready var _background: ColorRect = $Background
onready var _title_label: Label = $Center/Column/TitleLabel
onready var _grid_label: Label = $Center/Column/GridLabel
onready var _moves_label: Label = $Center/Column/MovesLabel
onready var _time_label: Label = $Center/Column/TimeLabel
onready var _play_again_button: Button = $Center/Column/PlayAgainButton
onready var _menu_button: Button = $Center/Column/MenuButton

func _ready() -> void:
	_background.color = Session.config.scheme.background

	var result: GameResult = Session.last_result
	if result == null:  
		result = GameResult.new(false, 0, 0.0, Session.config.grid_size)

	_title_label.text = "YOU WIN!" if result.won else "GAME OVER"
	_grid_label.text = "Grid: %d x %d" % [result.grid_size, result.grid_size]
	_moves_label.text = "Moves: %d" % result.moves
	_time_label.text = "Time: " + FormatUtils.mmss(result.seconds)

	_play_again_button.connect("pressed", self, "_on_play_again_pressed")
	_menu_button.connect("pressed", self, "_on_menu_pressed")

func _on_play_again_pressed() -> void:
	SceneManager.go_to(SceneManager.Screen.GAMEPLAY)
	AudioManager.play_sfx("buttonclick")

func _on_menu_pressed() -> void:
	SceneManager.go_to(SceneManager.Screen.MENU)
	AudioManager.play_sfx("buttonclick")
