extends Node3D

@export var burnt_material: StandardMaterial3D
@onready var anim: AnimationPlayer = %AnimationPlayer
@onready var timer_sfx: AudioStreamPlayer3D = %TimerSFX
@onready var fire_vfx: VFXFireController = %FireVFX
@onready var handle_interactable: InteractableComponent = %HandleInteractable
@onready var knob_interactable: InteractableComponent = %KnobInteractable
@onready var toaster_label: ToasterLabel = %ToasterLabel
@onready var keypad: ToasterKeypad = %ToasterKeypad
@onready var toaster_warning: ToasterWarning = %ToasterWarning

var serial_number: String = ""

func _ready() -> void:
	Global.game_started.connect(_on_game_started)
	Global.timer_started.connect(_on_timer_started)
	Global.game_over.connect(_on_game_over)

	handle_interactable.interacted.connect(_on_handle_interacted)
	knob_interactable.interacted.connect(_on_knob_interacted)
	keypad.ui.correct.connect(_on_keypad_correct)
	toaster_warning.complete.connect(_on_warning_correct)
	
	knob_interactable.enabled = false
	fire_vfx.stop()

func _generate_serial_number() -> void:
	serial_number = str(randi_range(int(pow(10, 7 - 1)), int(pow(10, 7) - 1))).replace("0", "1")
	toaster_label.change_serial_number(serial_number)
	keypad.ui.correct_value = serial_number

func _process(_delta: float) -> void:
	if Global.timer_active:
		burnt_material.albedo_color.a = 1.0 - (Global.timer / Global.timer_max)
		if Global.timer < 15.0:
			fire_vfx.play()

func _toast_made() -> void:
	anim.play("handle_up")
	fire_vfx.stop()
	Global.end_game()

func _on_warning_correct() -> void:
	_toast_made()

func _on_game_over() -> void:
	timer_sfx.stop()

func _on_timer_started() -> void:
	timer_sfx.play()
	keypad.appear()

func _on_keypad_correct() -> void:
	toaster_warning.enable_interaction()
	# _toast_made()

func _on_game_started() -> void:
	burnt_material.albedo_color.a = 0.0
	_generate_serial_number()
	anim.play("start_game")

func _on_handle_interacted() -> void:
	handle_interactable.enabled = false
	anim.play("handle_down")

	knob_interactable.enabled = true

func _on_knob_interacted() -> void:
	knob_interactable.enabled = false
	anim.play("knob_spin")
	await anim.animation_finished

	Global.start_timer()
