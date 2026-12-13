extends Sprite3D
class_name ToasterWarning

@onready var sticker_interaction: InteractableComponent = %StickerInteractable
@onready var keypad: ToasterKeypad = %ToasterKeypad

var _enabled: bool = false

func _ready() -> void:
	sticker_interaction.enabled = false

func enable_interaction() -> void:
	_enabled = true
	sticker_interaction.enabled = true
