extends Area3D
#TODO: how to handle the incrementally growing beanstalk

#TODO: Handle Interacting with crops

#Variables, states, and signals
@export var timeToGrow = 10
var croptime = Timer.new()
var grow = Globals.growState.SPROUT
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
	print("Growing")
	if grow == Globals.growState.SEEDLING:
		print("Fully grown.")
		grow = Globals.growState.GROWN
		startTime()
	if grow == Globals.growState.SPROUT:
		grow = Globals.growState.SEEDLING
		startTime()

func _on_area_entered(_area: Area3D) -> void:
	inWateringDistance.emit(grow)

#Change parent, update model to include pot, and queue free beanpot
func _on_bean_pots_in_planting_range(planted: Variant) -> void:
	get_tree
