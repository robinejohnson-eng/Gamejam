class_name State_Idle extends State


@onready var run : State = $"../Run"
@onready var jump : State = $"../Jump"
@onready var dash : State = $"../Dash"
@onready var dashstart : State = $"../DashStart"

#@onready var attack : State = $"../Attack"
func Enter() -> void:
	player.Anim_Manager("Idle")
	
	pass

# what happens when the player enters the state
func Exit() -> void:
	pass
func Process(_delta: float) -> State:
	
	if player.dir.x != 0:
		return run
	
	player.velocity.x = lerp(player.velocity.x, 0.0, 0.2)
	
	return null
# what happens during the physics_process update in this state	
func Physics(_delta: float) -> State:


	return null
# what handles the inputs in this state	
func HandleInput(_event:InputEvent) -> State:
	if _event.is_action_pressed("Jump") and player.is_on_floor():
		return jump
	if _event.is_action_pressed("Dash"):
		return dashstart
	return null
