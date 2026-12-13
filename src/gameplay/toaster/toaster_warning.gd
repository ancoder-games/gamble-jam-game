extends Sprite3D
class_name ToasterWarning

@onready var sticker_interaction: InteractableComponent = %StickerInteractable
@onready var sticker_interaction_collider: CollisionShape3D = %CollisionShape3D
@onready var keypad: ToasterKeypad = %ToasterKeypad
@onready var anim: AnimationPlayer = %AnimationPlayer

var _enabled: bool = false

signal complete

func _ready() -> void:
	keypad.ui.correct.connect(complete.emit)

	sticker_interaction.interacted.connect(_on_sticker_interacted)
	sticker_interaction.enabled = false

func _on_keypad_complete() -> void:
	complete.emit()
	_enabled = false

func _on_sticker_interacted() -> void:
	anim.play("disappear")
	sticker_interaction.enabled = false
	sticker_interaction_collider.disabled = true

func enable_interaction() -> void:
	_enabled = true
	sticker_interaction.enabled = true

func _process(_delta: float) -> void:
	if _enabled:
		keypad.ui.correct_value = str(floori(fmod(Global.timer, 60)))[-1].repeat(7)
