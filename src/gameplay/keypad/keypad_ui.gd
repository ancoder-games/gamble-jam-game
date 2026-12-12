extends Control
class_name KeypadUI

@onready var button_container: GridContainer = %ButtonContainer
@onready var input_display: LineEdit = %InputDisplay
@onready var anim: AnimationPlayer = %AnimationPlayer
@onready var beep_sfx: AudioStreamPlayer = %BeepSFX

var value: String:
	get(): return input_display.text
var correct_value: String = ""
var enabled: bool = true

signal correct

func _ready() -> void:
	for node: Node in button_container.get_children():
		if node is Button:
			(node as Button).pressed.connect(_on_button_pressed.bind(node.name))
			(node as Button).button_down.connect(_on_button_down.bind(int(node.name)))

func _on_button_down(button: int) -> void:
	beep_sfx.pitch_scale = 0.65 + (0.025 * button)
	beep_sfx.play()

func _on_button_pressed(button: String) -> void:
	if not enabled: return
	input_display.text += button
	
	if input_display.text.length() == input_display.max_length:
		if input_display.text == correct_value:
			anim.play("correct")
			correct.emit()
			enabled = false
		else:
			anim.play("incorrect")
