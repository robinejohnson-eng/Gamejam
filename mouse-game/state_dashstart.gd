class_name State_DashStart extends State

var dashing = false
@export var dashspeed =800
@onready var idle : State = $"../Idle"
@onready var run : State = $"../Run"
var start_dash = false 
@onready var anim_player = $"../../AnimationPlayer"
@onready var dash : State = $"../Dash"
@onready var dash_Timer = $"../../Dash_Timer"

#@onready var hurtbox : HurtBox = $"../../Interaction/Hurtbox"
func Enter() -> void:
	player.flip_lock = true
	player.Anim_Manager("Dash_Start")
	dash_Timer.start()

# what happens when the player enters the state
func Exit() -> void:
	
	start_dash = false
	dashing = true
	pass
func Process(_delta: float) -> State:
	

	if start_dash:
		return dash
	return null
	
# what happens during the physics_process update in this state	
func Physics(_delta: float) -> State:
	
	return null
# what handles the inputs in this state	
func HandleInput(_event:InputEvent) -> State:
	
	
	
	return null
func EndDash() -> void:
	dashing = false
	pass


func _on_dash_timer_timeout() -> void:
	start_dash = true
	pass # Replace with function body.
