class_name State_Dash extends State

var dashing = false
@export var dashspeed =400
@onready var idle : State = $"../Idle"
@onready var run : State = $"../Run"
@onready var dashend : State = $"../DashEnd"
@onready var anim_player = $"../../AnimationPlayer"


#@onready var hurtbox : HurtBox = $"../../Interaction/Hurtbox"
func Enter() -> void:
	player.flip_lock = true
	player.Anim_Manager("Dash")
	dashing = true
	player.velocity.x = player.sprite.scale.x * dashspeed
	await get_tree().create_timer(0.3).timeout
	EndDash()
	pass

# what happens when the player enters the state
func Exit() -> void:
	
	dashing = false
	player.flip_lock = false
	pass
func Process(_delta: float) -> State:
	

	if !dashing:
		return dashend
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
