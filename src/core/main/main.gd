extends Node

@onready var camera_rig: CameraRig = %CameraRig

func _ready() -> void:
	Global.game_started.connect(_on_game_started)

	camera_rig.enabled = false
	camera_rig.camera.fov = 65.0

func _on_game_started() -> void:
	camera_rig.enabled = true

func _process(delta: float) -> void:
	# Make toaster spin in the main menu
	if not Global.game_active:
		camera_rig.rotation_degrees.y += 15 * delta
