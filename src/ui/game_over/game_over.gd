extends Control

@onready var anim: AnimationPlayer = %AnimationPlayer
@onready var header: Label = %Header
@onready var subtext: Label = %Subtext
@onready var main_menu_button: Button = %MainMenu

func _ready() -> void:
	Global.game_over.connect(_on_game_over)

	main_menu_button.pressed.connect(_on_main_menu_pressed)

func _on_game_over() -> void:
	if Global.timer <= 0:
		header.text = "You made coal!"
		subtext.text = "\"It's a fire hazard!\""
	elif Global.timer <= 15:
		header.text = "You made toast?"
		subtext.text = "\"Just a little burnt!\""
	elif Global.timer <= 60:
		header.text = "You made \"toast\"!"
		subtext.text = "\"Is this edible?\""
	else:
		header.text = "You made toast!"
		subtext.text = "In record time!"

	anim.play("appear")

func _on_main_menu_pressed() -> void:
	get_tree().reload_current_scene()
