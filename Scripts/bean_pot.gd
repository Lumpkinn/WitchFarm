extends Node3D
#TODO: detect when the player enters the area, and then allow for the plant button to show up.

var Planted: bool = false
signal inPlantingRange(planted)

func _ready() -> void:
	pass # Replace with function body.

func _process(_delta: float) -> void:
	pass

func _on_pot_area_area_entered(_area: Area3D) -> void:
	inPlantingRange.emit(Planted)
	#Remove the pot 
	print("THE POT IS BEING QUEUE_FREED, MAKE SURE TO UPDATE THE PLANT'S SPRITE TO INCLUDE IT!!!!!")
	#queue_free()
