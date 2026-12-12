extends Node3D

@onready var anim: AnimationPlayer = %AnimationPlayer
@onready var handle_interactable: InteractableComponent = %HandleInteractable
@onready var knob_interactable: InteractableComponent = %KnobInteractable
@onready var timer_sfx: AudioStreamPlayer3D = %TimerSFX


func _ready() -> void:
	Global.game_started.connect(_on_game_started)
	Global.timer_started.connect(_on_timer_started)

	handle_interactable.interacted.connect(_on_handle_interacted)
	knob_interactable.interacted.connect(_on_knob_interacted)
	
	knob_interactable.enabled = false

func _on_timer_started() -> void:
	timer_sfx.play()

func _on_game_started() -> void:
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