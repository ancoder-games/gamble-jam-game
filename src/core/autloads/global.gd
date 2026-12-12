extends Node

signal game_started

var game_active: bool = false

func start_game() -> void:
	game_active = true
	game_started.emit()
