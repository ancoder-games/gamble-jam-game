extends Sprite3D
class_name ToasterLabel

@onready var label: Label3D = %Label3D

const text_template: String = "Model: T04573R\n\nS/N: %s"

func change_serial_number(sn: int) -> void:
	label.text = text_template % str(sn)