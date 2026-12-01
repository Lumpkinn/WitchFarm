extends Area3D
#TODO: how to handle the incrementally growing beanstalk
#TODO: Handle Interacting with crops

#States for the type of crop, and how far along they are.

var grow = Globals.growState.sprout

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
	if grow == Globals.growState.seedling:
		grow = Globals.growState.grown
		startTime()
	if grow == Globals.growState.sprout:
		grow = Globals.growState.seedling
		startTime()
