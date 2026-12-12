extends Control

@onready var anim: AnimationPlayer = %AnimationPlayer
@onready var timer_label: Label = %Timer

func _ready() -> void:
	Global.timer_started.connect(_on_timer_started)
	Global.game_over.connect(_on_game_over)

func _process(_delta: float) -> void:
	if visible:
		timer_label.text = "%02d:%02d" % [floor(Global.timer / 60), fmod(Global.timer, 60)]
		if Global.timer < 30.0 and not anim.is_playing():
			anim.play("flash")

func _on_timer_started() -> void:
	anim.play("RESET")
	anim.play("appear")

func _on_game_over() -> void:
	anim.play("disappear")
