extends CharacterBody3D
var PlayerSpeed = 5.0
const JUMP_VELOCITY = 4.5
var Interactable: bool = false
var currentAction = Globals.PlayerAction.NONE
#TODO: Work with interactable stuff, add in the animations

#State machine for player

var state = Globals.PlayerState.IDLE

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		state = Globals.PlayerState.FALLING
		velocity += get_gravity() * delta
	else:
		state = Globals.PlayerState.IDLE
	if state == Globals.PlayerState.WALKING:
		PlayerSpeed = 5.0

#Sprint code
	if Input.is_action_just_pressed("Sprint") and state != Globals.PlayerState.JUMP:
		state = Globals.PlayerState.SPRINTING
		PlayerSpeed = PlayerSpeed * 1.3
#Jump Code
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		state = Globals.PlayerState.JUMP
		velocity.y = JUMP_VELOCITY
	
#Plant code
	if Input.is_action_just_pressed("Plant"):
		print("Planting bean")
#interact code
#TODO: how will this be handled? multiple tools, or will we have a seperate statemachine that'll determine what action to take?
	if Input.is_action_just_pressed("Interact"):
		print("Interacting")
		if currentAction == Globals.PlayerAction.WATER:
			print("Watering plant")
		if currentAction == Globals.PlayerAction.NONE:
			print("Nothing at all")
	#Handles movement
	var input_dir := Input.get_vector("Left", "Right", "Up", "Down")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	#Moves or stops player
	if direction:
		if state != Globals.PlayerState.SPRINTING:
			state = Globals.PlayerState.WALKING
		velocity.x = direction.x * PlayerSpeed
		velocity.z = direction.z * PlayerSpeed
	else:
		velocity.x = move_toward(velocity.x, 0, PlayerSpeed)
		velocity.z = move_toward(velocity.z, 0, PlayerSpeed)


	move_and_slide()

#Interacting with objects.
func _on_interact_area_area_shape_entered(area_rid: RID, area: Area3D, area_shape_index: int, local_shape_index: int) -> void:
	#TODO: Get the specific Object that is in range, and allow player to interact with it. 
	Interactable = true
	state = Globals.PlayerState.INACTION


func _on_crop_area_in_watering_distance(grow: Variant) -> void:
	print("water")
	currentAction = Globals.PlayerAction.WATER
