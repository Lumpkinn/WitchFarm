extends Area3D
#TODO: Make sprite for the final bean stage, and then allow for it to be harvested.

#Animation code
@onready var PlayAnim = $AnimatedSprite3D
var anim = ["SproutIdle","BeanSeedling", "BeanGrown"]
var currentanim

#Variables, states, and signals
@export var timeToGrow = 10
var croptime = Timer.new()
var grow = Globals.growState.SPROUT
signal inWateringDistance(grow)
signal fullyGrown
signal CanGrow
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
#TODO: make watering mandatory.
#Runs after one stage of growing is finished.
func nextGrowState() -> void:
	print("Growing")
	if grow == Globals.growState.SEEDLING:
		print("Fully grown.")
		currentanim = currentanim + 1
		$AnimatedSprite3D.scale = $AnimatedSprite3D.scale * (1.5)
		PlayAnim.play(anim[currentanim])
		grow = Globals.growState.GROWN
		fullyGrown.emit()
	if grow == Globals.growState.SPROUT:
		currentanim = currentanim + 1
		PlayAnim.play(anim[currentanim])
		grow = Globals.growState.SEEDLING
		startTime()
#For changing player interaction to watering
func _on_area_entered(_area: Area3D) -> void:
	inWateringDistance.emit(grow)
#Change parent, update model to include pot, and queue free beanpot
func _on_bean_pots_in_planting_range(planted: Variant) -> void:
	CanGrow.emit()
func _on_player_char_beanharvested() -> void:
	print("Bean harvested, should be freed")
	queue_free()
