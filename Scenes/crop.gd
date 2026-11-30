extends Area3D
#TODO: Create Sprites for different types of crops, and handle them
#TODO: Handle Interacting with crops

#States for the type of crop, and how far along they are.
enum cropType {corn, tomato, berry, lettuce, radish}
var cropState = cropType.corn
enum growState {sprout, seedling, grown}
var grow = growState.sprout

#Variables
@export var timeToGrow = 300
var croptime = Timer.new()


func _ready() -> void:
	#Handling timer
	croptime.autostart = true
	startTime()

#creates a timer
func startTime() -> void:
	croptime.start(timeToGrow)
	add_child(croptime)
	croptime.timeout.connect(nextGrowState)
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func nextGrowState() -> void:
	print("Grow")
	if grow == growState.seedling:
		grow = growState.grown
		startTime()
	if grow == growState.sprout:
		grow = growState.seedling
		startTime()
