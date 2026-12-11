extends Area3D
class_name InteractableComponent

const outline_material: Material = preload("uid://k3jqhnm0wr30")

@export var enabled: bool = true
@export var mesh: MeshInstance3D

func _ready() -> void:
	monitorable = false
	monitoring = false

func _mouse_enter() -> void:
	if !enabled: return

	if mesh != null:
		mesh.material_overlay = outline_material

func _mouse_exit() -> void:
	if !enabled: return
	
	if mesh != null:
		mesh.material_overlay = null