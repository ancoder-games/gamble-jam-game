extends Node3D
class_name CameraRig

@export var enabled: bool = true
@export var sensitivity: float = 0.01
@export var zoom_sensitivity: float = 0.1

@onready var camera: Camera3D = %Camera

var relative: Vector2 = Vector2.ZERO
var target_zoom: float = 1.0

func _input(event: InputEvent) -> void:
	if not enabled: return

	if event is InputEventMouseButton:
		var e: InputEventMouseButton = event
		if e.is_pressed():
			if e.button_index == MOUSE_BUTTON_WHEEL_UP:
				target_zoom -= zoom_sensitivity

			if e.button_index == MOUSE_BUTTON_WHEEL_DOWN:
				target_zoom += zoom_sensitivity

			target_zoom = clampf(target_zoom, 0.65, 2.0)

	if event is InputEventMouseMotion:
		var e: InputEventMouseMotion = event

		relative += e.relative

func _process(delta: float) -> void:
	if not enabled: return

	if Input.is_action_pressed("drag"):
		rotation.y -= relative.x * sensitivity
		rotation.x -= relative.y * sensitivity

		rotation.x = clampf(rotation.x, deg_to_rad(-90), deg_to_rad(90))

	relative = Vector2.ZERO
	
	camera.fov = lerpf(camera.fov, target_zoom * 75.0, delta * 10.0)
