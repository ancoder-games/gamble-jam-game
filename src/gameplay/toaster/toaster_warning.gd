extends Sprite3D
class_name ToasterWarning

@onready var sticker_interaction: InteractableComponent = %StickerInteractable
@onready var sticker_interaction_collider: CollisionShape3D = %CollisionShape3D
@onready var keypad: ToasterKeypad = %ToasterKeypad
@onready var anim: AnimationPlayer = %AnimationPlayer

var _enabled: bool = false

func _ready() -> void:
	sticker_interaction.interacted.connect(_on_sticker_interacted)

	sticker_interaction.enabled = false

func _on_sticker_interacted() -> void:
	anim.play("disappear")
	sticker_interaction.enabled = false
	sticker_interaction_collider.disabled = true

func enable_interaction() -> void:
	_enabled = true
	sticker_interaction.enabled = true
