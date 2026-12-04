extends Control
@onready var textLabel = $BeanCount
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	textLabel.set_text("Beans: " + str(Globals.beancount))
