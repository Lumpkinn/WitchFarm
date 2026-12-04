extends Area3D
#TODO: how to handle the incrementally growing beanstalk
#TODO: Change the animations with each time it grows.s
#TODO: Handle Interacting with crops
@onready var PlayAnim = $AnimatedSprite3D
var anim = ["SproutIdle","BeanSeedling" ]
var currentanim
#Variables, states, and signals
@export var timeToGrow = 10
var croptime = Timer.new()
var grow = Globals.growState.SPROUT
signal inWateringDistance(grow)
signal fullyGrown
func _ready() -> void:
	currentanim = 0
	PlayAnim.play(anim[currentanim])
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
		fullyGrown.emit()
	if grow == Globals.growState.SPROUT:
		currentanim = currentanim + 1
		PlayAnim.play(anim[currentanim])
		grow = Globals.growState.SEEDLING
		startTime()

func _on_area_entered(_area: Area3D) -> void:
	inWateringDistance.emit(grow)

#Change parent, update model to include pot, and queue free beanpot
func _on_bean_pots_in_planting_range(planted: Variant) -> void:
	get_tree

func _on_player_char_beanharvested() -> void:
	queue_free()
