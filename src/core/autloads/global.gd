extends Node

signal game_started
signal timer_started

var game_active: bool = false
var timer_active: bool = false
var timer: float = 0.0

func start_game() -> void:
	game_active = true
	game_started.emit()

func start_timer() -> void:
	timer_active = true
	timer_started.emit()

func _process(delta: float) -> void:
	if timer_active:
		timer += delta