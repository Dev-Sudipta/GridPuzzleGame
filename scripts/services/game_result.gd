class_name GameResult
extends Reference

var won: bool
var moves: int
var seconds: float
var grid_size: int

func _init(p_won: bool, p_moves: int, p_seconds: float, p_grid_size: int) -> void:
	won = p_won
	moves = p_moves
	seconds = p_seconds
	grid_size = p_grid_size
