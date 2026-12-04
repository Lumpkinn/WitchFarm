extends Node3D
#TODO: detect when the player enters the area, and then allow for the plant button to show up.

@onready var beanplant = preload("res://Scenes/Bean.tscn")
var NumberOfPots = Globals.AvailiblePots.ONE
var Planted: bool = false
var interactable = true
signal inPlantingRange(planted)

func _ready() -> void:
	pass # Replace with function body.

func _process(_delta: float) -> void:
	pass

func _on_pot_area_area_entered(_area: Area3D) -> void:
	if interactable == true:
		inPlantingRange.emit(Planted)
	print("CanPlant")



func _on_player_char_bean_planted() -> void:
	interactable = false
	#adding in plant as a child, make sure that it shows up properly (Namely, it sits uptop the pot)!!!
	var plant = beanplant.instantiate()
	add_child(plant)
	#This is just to get it to show up for now. Make sure to snap it to the top of the plant later!
	plant.position.y = 1.5
	
