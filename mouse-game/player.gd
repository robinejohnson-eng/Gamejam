class_name Player extends CharacterBody2D




@onready var state_machine : PlayerStateMachine = $State_Machine
@onready var sprite : Sprite2D = $Sprite2D
@onready var anim_player = $AnimationPlayer
var dir : Vector2 = Vector2.ZERO
var flip_lock = false
func _ready() -> void:
	state_machine.initialize(self)
	
	pass

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta 

	# Handle jump.
	

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	dir.x = Input.get_axis("ui_left", "ui_right")
	dir.y = Input.get_axis("ui_up", "ui_down")
	
	switch_directions()
	move_and_slide()
func switch_directions():
	if dir.x and !flip_lock:
		sprite.scale.x = dir.x
	pass
func Anim_Manager(state : String) -> void:
	anim_player.play(state)
			
	pass
