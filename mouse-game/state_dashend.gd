class_name State_Dashend extends State

var dashing = false
@export var dashspeed =400
@onready var idle : State = $"../Idle"
@onready var run : State = $"../Run"

@onready var anim_player = $"../../AnimationPlayer"


#@onready var hurtbox : HurtBox = $"../../Interaction/Hurtbox"
func Enter() -> void:
	player.flip_lock = true
	player.Anim_Manager("Dashend")
	dashing = true
	player.velocity.x = lerp(player.velocity.x, 0.0, 0.7)
	await get_tree().create_timer(0.4).timeout
	EndDash()
	pass

# what happens when the player enters the state
func Exit() -> void:
	
	dashing = false
	player.flip_lock = false
	pass
func Process(_delta: float) -> State:
	

	if !dashing:
		if player.dir.x == 0:
			return idle
		else:
			return run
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
