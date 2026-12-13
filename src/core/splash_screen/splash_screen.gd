extends Node

@export_file("*.*scn") var next_scene: String = ""

@onready var splash_screen_ui: SplashScreenUI = %SplashScreenUI

func _ready() -> void:
	var scene: PackedScene = load(next_scene)
	
	# Wait for shaders/materials to cache to prevent stutters later
	await get_tree().create_timer(4.0).timeout
	
	splash_screen_ui.reveal()

	get_tree().change_scene_to_packed(scene)
