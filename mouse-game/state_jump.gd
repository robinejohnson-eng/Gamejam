class_name State_jump extends State


@onready var run : State = $"../Run"
@onready var idle : State = $"../Idle"
@onready var apex : State = $"../Apex"
@onready var fall : State = $"../Fall"
@export var  horizontal_speed =150
@export var JUMP_VELOCITY = -350
@onready var dashstart : State = $"../DashStart"
#@onready var attack : State = $"../Attack"
func Enter() -> void:

	player.velocity.y = JUMP_VELOCITY

	player.Anim_Manager("Jump")
	pass

# what happens when the player enters the state
func Exit() -> void:
	pass
func Process(_delta: float) -> State:
	player.velocity.x = player.dir.x * horizontal_speed
	if player.is_on_floor() and player.dir.x == 0:
		return idle
	if player.is_on_floor() and player.dir.x != 0:
		return run
	if player.velocity.y >= -75 and player.velocity.y <= 75 and !player.is_on_floor():
		return apex
	
	if player.velocity.y >= 75  and !player.is_on_floor():
		return fall
	
	return null
	
# what happens during the physics_process update in this state	
func Physics(_delta: float) -> State:


	return null
# what handles the inputs in this state	
func HandleInput(_event:InputEvent) -> State:
	#if _event.is_action_pressed("Attack"):
		#return attack
	if _event.is_action_pressed("Dash"):
		return dashstart
	
	return null
