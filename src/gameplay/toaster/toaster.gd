extends Node3D

@onready var anim: AnimationPlayer = %AnimationPlayer
@onready var handle_interactable: InteractableComponent = %HandleInteractable
@onready var knob_interactable: InteractableComponent = %KnobInteractable

func _ready() -> void:
	handle_interactable.interacted.connect(_on_handle_interacted)
	knob_interactable.interacted.connect(_on_knob_interacted)

func _on_handle_interacted() -> void:
	handle_interactable.enabled = false
	anim.play("handle_down")

func _on_knob_interacted() -> void:
	knob_interactable.enabled = false
	anim.play("knob_spin")