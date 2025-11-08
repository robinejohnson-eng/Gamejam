class_name State_Run extends State


@export var SPEED = 250.0
@onready var idle : State = $"../Idle"
@onready var dashstart : State = $"../DashStart"
@onready var jump : State = $"../Jump"
#@onready var attack : State = $"../Attack"
func Enter() -> void:
	player.Anim_Manager("Run")
	pass

# what happens when the player enters the state
func Exit() -> void:
	pass
func Process(_delta: float) -> State:
	#	return attack
	
	
	if player.dir.x == 0:
		return idle
	if player.dir.x!=0:
		player.velocity.x = player.dir.x *SPEED

		player.Anim_Manager("Run")
	return null
# what happens during the physics_process update in this state	
func Physics(_delta: float) -> State:


	return null
# what handles the inputs in this state	
func HandleInput(_event:InputEvent) -> State:
	#if _event.is_action_pressed("Attack"):
	if _event.is_action_pressed("Jump") and player.is_on_floor():
		return jump	
	if _event.is_action_pressed("Dash"):
		return dashstart
	
	return null
