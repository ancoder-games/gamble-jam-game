extends Node

signal game_started
signal timer_started
signal game_over

var game_active: bool = false
var timer_active: bool = false
var timer_max: float = 60.0 * 3
var timer: float = 0.0

func start_game() -> void:
	timer = timer_max
	game_active = true
	game_started.emit()

func start_timer() -> void:
	timer_active = true
	timer_started.emit()

func end_game() -> void:
	game_active = false
	timer_active = false
	game_over.emit()

func _process(delta: float) -> void:
	if timer_active:
		timer -= delta
		timer = max(timer, 0.0)
		if timer <= 0.0:
			end_game()