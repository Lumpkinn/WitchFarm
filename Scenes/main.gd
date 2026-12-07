extends Node3D
@onready var cameras= [$Envi/Cameras/ViewingCams2,$Envi/Cameras/ViewingCams]
var currentcam = 0
@onready var pot = preload("res://Scenes/BeanPot.tscn")

func _unhandled_input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("Rotate Camera"):
		print("camera")
		currentcam += 1 
		cameras[(currentcam%2)].current = true

func _process(delta: float) -> void:
	if Globals.totalbeans % 3 == 0 and Globals.totalbeans != 0 and Globals.totalbeans < 12:
		newPot()
		#TODO: Add new rewards, rn its just pots.
		
func newPot() -> void:
	var beanpot = pot.instantiate()
	$Pots.add_child(beanpot)
	beanpot.position = $Pots/BeanPots.position
	beanpot.position.x -= 10
	beanpot.scale = Vector3(2,2,2)
	Globals.totalbeans += 1
	
