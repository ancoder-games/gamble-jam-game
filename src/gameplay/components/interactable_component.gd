extends Area3D
class_name InteractableComponent

const outline_material: Material = preload("uid://k3jqhnm0wr30")

@export var enabled: bool = true:
	set(value): _mouse_exit(); enabled = value

@export var mesh: GeometryInstance3D

signal interacted
signal hover_start
signal hover_end

var hovered: bool = false

func _ready() -> void:
	monitorable = false
	monitoring = false

func _mouse_enter() -> void:
	if !enabled: return

	if mesh != null:
		mesh.material_overlay = outline_material

	hovered = true
	hover_start.emit()
	Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND)

func _mouse_exit() -> void:
	if !enabled: return
	
	if mesh != null:
		mesh.material_overlay = null

	hovered = false
	hover_end.emit()
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)

func _physics_process(_delta: float) -> void:
	if enabled and Input.is_action_just_pressed("interacted") and hovered:
		interacted.emit()
