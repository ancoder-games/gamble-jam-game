extends Node

@onready var camera_rig: CameraRig = %CameraRig
@onready var bgm_anim: AnimationPlayer = %BGMAnim

func _ready() -> void:
	Global.game_started.connect(_on_game_started)
	Global.game_over.connect(_on_game_over)

	camera_rig.enabled = false
	camera_rig.camera.fov = 70.0

	bgm_anim.play("bgm_in")

func _on_game_started() -> void:
	bgm_anim.play("bgm_out")
	camera_rig.enabled = true

	# Move the camera down from menu's centering
	create_tween().tween_property(camera_rig, "global_position", Vector3.ZERO, 0.2).set_trans(Tween.TRANS_CUBIC)

func _on_game_over() -> void:
	bgm_anim.play("bgm_in")
	camera_rig.enabled = false
	camera_rig.camera.fov = 70.0
	camera_rig.global_position = Vector3(0, -0.085, 0)

func _process(delta: float) -> void:
	# Make toaster spin in the main menu
	if not Global.game_active:
		camera_rig.rotation_degrees.y += 15 * delta
