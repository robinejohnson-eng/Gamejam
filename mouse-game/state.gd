class_name State extends Node

static var player: Player

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# what happens during the_process update in this state

# what happens when the player enters the state
func Enter() -> void:
	pass

# what happens when the player enters the state
func Exit() -> void:
	pass
func Process(_delta: float) -> State:
	
	
	return null
	
# what happens during the physics_process update in this state	
func Physics(_delta: float) -> State:


	return null
# what handles the inputs in this state	
func HandleInput(_event:InputEvent) -> State:
	
	
	return null
