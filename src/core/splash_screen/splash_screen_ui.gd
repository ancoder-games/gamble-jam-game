extends CanvasLayer
class_name SplashScreenUI

@onready var anim: AnimationPlayer = %AnimationPlayer

func reveal() -> void:
	reparent(get_tree().root)
	# Wait for load
	await get_tree().create_timer(0.1).timeout
	anim.play("fade_out")
