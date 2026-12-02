extends Node3D

@onready var pivot = $Envi/Node3D
@onready var camera = $Envi/Node3D/PivotPoint/Camera3D
# Camera code.
func _unhandled_input(_event: InputEvent) -> void:
	if Input.is_action_pressed("Rotate Camera"):
		print("Rotate")
		#TODO: Smoother rotation, most likely by using a vector
		pivot.rotation.y += .1
	
