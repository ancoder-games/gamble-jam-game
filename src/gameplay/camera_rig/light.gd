extends DirectionalLight3D

@export var camera_rig: CameraRig

func _process(_delta: float) -> void:
	rotation.y = camera_rig.rotation.y + deg_to_rad(180)
