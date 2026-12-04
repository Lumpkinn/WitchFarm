extends CharacterBody3D
const PLAYER_SPEED = 10
const JUMP_VELOCITY = 7.5
var SprintBoost = 0
var Interactable: bool = false

#Camera
@onready var pivot = $Envi/Node3D
@onready var camera = $Envi/Node3D/PivotPoint/Camera3D

signal BeanPlanted
signal beanharvested
#TODO: Work with interactable stuff, add in the animations

#State machine for player
var currentAction = Globals.PlayerAction.NONE
var state = Globals.PlayerState.IDLE

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		state = Globals.PlayerState.FALLING
		velocity += get_gravity() * delta
	else:
		state = Globals.PlayerState.IDLE
#Sprint code
	if Input.is_action_pressed("Sprint") and state != Globals.PlayerState.JUMP:
		state = Globals.PlayerState.SPRINTING
		SprintBoost = 10
	else: 
		SprintBoost = 0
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
		elif currentAction == Globals.PlayerAction.PLANT:
			print("Planting")
			BeanPlanted.emit()
		elif currentAction == Globals.PlayerAction.HARVEST:
			print("Harvesting")
			Globals.beancount += 1
			beanharvested.emit()
		elif currentAction == Globals.PlayerAction.SELL:
			print("selling")
			if Globals.beancount > 0:
				Globals.beancount -= 1
				#TODO: randomly throw out rewards to the player, and make sure to show the UI to the player constantly.
			pass
		else:
			print("Nothing happened.")
			
	#Handles movement
	var input_dir := Input.get_vector("Left", "Right", "Up", "Down")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	#Moves or stops player
	if direction:
		if state != Globals.PlayerState.SPRINTING:
			state = Globals.PlayerState.WALKING
		velocity.x = direction.x * (PLAYER_SPEED + SprintBoost)
		velocity.z = direction.z * (PLAYER_SPEED + SprintBoost)
	else:
		velocity.x = move_toward(velocity.x, 0, PLAYER_SPEED)
		velocity.z = move_toward(velocity.z, 0, PLAYER_SPEED)


	move_and_slide()
#Interacting with objects.
func _on_interact_area_area_shape_entered(_area_rid: RID, _area: Area3D, _area_shape_index: int, _local_shape_index: int) -> void:
	#TODO: Get the specific Object that is in range, and allow player to interact with it. 
	Interactable = true
	state = Globals.PlayerState.INACTION

func _on_crop_area_in_watering_distance(_grow: Variant) -> void:
	print("water")
	currentAction = Globals.PlayerAction.WATER

func _on_bean_pots_in_planting_range(_planted: Variant) -> void:
	print("Plant")
	currentAction = Globals.PlayerAction.PLANT

func _on_cart_sell_radius() -> void:
	print("Sell")
	currentAction = Globals.PlayerAction.SELL

func _on_crop_area_fully_grown() -> void:
	pass # Replace with function body.
