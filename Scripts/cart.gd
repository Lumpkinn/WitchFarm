extends Node3D
#TODO: implement harvesting. After thats done, keep count of how many bean they have, and add that to their total beans sold.
#rewards are randomized
signal SellRadius
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

func _on_area_3d_area_entered(area: Area3D) -> void:
	SellRadius.emit()


func _on_player_char_beansold() -> void:
	if Globals.beancount > 0:
				Globals.beancount -= 1
	print("Sold")
