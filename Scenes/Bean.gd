extends Area3D
#TODO: how to handle the incrementally growing beanstalk
#TODO: Handle Interacting with crops

#States for the type of crop, and how far along they are.

var grow = Globals.growState.SPROUT

#Variables
@export var timeToGrow = 300
var croptime = Timer.new()

signal inWateringDistance(grow)

func _ready() -> void:
	#Handling timer
	croptime.autostart = true
	startTime()
#creates a timer
func startTime() -> void:
	add_child(croptime)
	croptime.start(timeToGrow)
	croptime.timeout.connect(nextGrowState)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func nextGrowState() -> void:
	print("Grow")
	if grow == Globals.growState.SEEDLING:
		grow = Globals.growState.GROWN
		startTime()
	if grow == Globals.growState.SPROUT:
		grow = Globals.growState.SEEDLING
		startTime()

func _on_area_entered(area: Area3D) -> void:
	inWateringDistance.emit(grow)
