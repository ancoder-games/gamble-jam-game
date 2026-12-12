extends Control

@onready var play_button: Button = %PlayButton
@onready var anim: AnimationPlayer = %AnimationPlayer

func _ready() -> void:
	play_button.pressed.connect(_on_play_button_pressed)

func _on_play_button_pressed() -> void:
	Global.start_game()
	anim.play("disappear")
