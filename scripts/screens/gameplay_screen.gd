extends Control


const GridItemScene = preload("res://scenes/grid_item.tscn")

var _model: GridModel
var _scheme: ColorScheme
var _items := {}         
var _moves := 0
var _elapsed := 0.0
var _finished := false

onready var _background: ColorRect = $Background
onready var _moves_label: Label = $Margin/Column/StatsRow/MovesLabel
onready var _time_label: Label = $Margin/Column/StatsRow/TimeLabel
onready var _reset_button: Button = $Margin/Column/ButtonRow/ResetButton
onready var _menu_button: Button = $Margin/Column/ButtonRow/MenuButton
onready var _grid_container: GridContainer = $Margin/Column/GridArea/GridContainer

func _ready() -> void:
	var config: GameConfig = Session.config
	_scheme = config.scheme
	_background.color = _scheme.background

	_model = GridModel.new(config.grid_size, config.grid_size, config.toggle_pattern)
	_model.generate()
	_create_grid_items()

	_model.connect("cell_toggled", self, "_on_cell_toggled")
	_model.connect("grid_reset", self, "_on_grid_reset")
	_model.connect("solved", self, "_on_solved")
	_reset_button.connect("pressed", self, "_on_reset_pressed")
	_menu_button.connect("pressed", self, "_on_menu_pressed")

	_update_moves_label()
	_update_time_label()

func _process(delta: float) -> void:
	if _finished:
		return
	var previous_second := int(_elapsed)
	_elapsed += delta
	if int(_elapsed) != previous_second:
		_update_time_label()


func _create_grid_items() -> void:
	_grid_container.columns = _model.width
	for y in range(_model.height):
		for x in range(_model.width):
			var item = GridItemScene.instance()
			item.setup(x, y, _scheme.color_for(_model.get_state(x, y)))
			item.connect("pressed", self, "_on_item_pressed")
			_grid_container.add_child(item)
			item.play_intro((x + y) * 0.06) 
			_items[Vector2(x, y)] = item



func _on_item_pressed(x: int, y: int) -> void:
	if _finished:
		return
	_moves += 1
	AudioManager.play_sfx("gridclick")
	_update_moves_label()
	_model.press(x, y) 
	var limit: int = Session.config.move_limit
	if not _finished and limit > 0 and _moves >= limit:
		_finish(false)

func _on_reset_pressed() -> void:
	if _finished:
		return
	_model.reset()
	_moves = 0
	_elapsed = 0.0
	_update_moves_label()
	_update_time_label()
	AudioManager.play_sfx("buttonclick")

func _on_menu_pressed() -> void:
	SceneManager.go_to(SceneManager.Screen.MENU)
	AudioManager.play_sfx("buttonclick")



func _on_cell_toggled(x: int, y: int, state: int) -> void:
	_items[Vector2(x, y)].set_color(_scheme.color_for(state))

func _on_grid_reset() -> void:
	for pos in _items:
		var item = _items[pos]
		item.set_color(_scheme.color_for(_model.get_state(int(pos.x), int(pos.y))), false)
		item.play_intro((pos.x + pos.y) * 0.05)  

func _on_solved() -> void:
	_finish(true)



func _update_moves_label() -> void:
	var limit: int = Session.config.move_limit
	if limit > 0:
		_moves_label.text = "Moves: %d / %d" % [_moves, limit]
	else:
		_moves_label.text = "Moves: %d" % _moves

func _update_time_label() -> void:
	_time_label.text = "Time: " + FormatUtils.mmss(_elapsed)

func _finish(won: bool) -> void:
	_finished = true
	AudioManager.play_sfx("win")
	Session.last_result = GameResult.new(won, _moves, _elapsed, Session.config.grid_size)
	yield(get_tree().create_timer(0.6), "timeout") 
	SceneManager.go_to(SceneManager.Screen.RESULT)
