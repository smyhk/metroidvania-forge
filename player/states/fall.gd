class_name PlayerStateFall extends PlayerState

@export var coyote_time: float = 0.125
@export var jump_butter_time: float = 0.2
@export var fall_gravity_multiplier: float = 1.165

var coyote_timer: float = 0.0
var buffer_timer: float = 0.0


# What happens when the state is initialized?
func init() -> void:
	pass


# What happens when we enter this state?
func enter() -> void:
	# Play animation
	
	player.gravity_multiplier = fall_gravity_multiplier
	if player.previous_state == jump:
		coyote_timer = 0.0
	else:
		coyote_timer = coyote_time


# What happens when we exit this state?
func exit() -> void:
	player.gravity_multiplier = 1.0


# What happens when input is pressed?
func handle_input(event: InputEvent) -> PlayerState:
	# Handle inputs
	if event.is_action_pressed("jump"):
		if coyote_timer > 0.0:
			return jump
		else:
			buffer_timer = jump_butter_time
	
	return next_state


# What happens each tick in this state?
func process(delta: float) -> PlayerState:
	coyote_timer -= delta
	buffer_timer -= delta
	
	return next_state


# What happens each physics_process tick in this state?
func physics_process(_delta: float) -> PlayerState:
	if player.is_on_floor():
		player.add_jump_debug_indicator(Color.RED)
		
		# Allow player to jump if they are close enough
		if buffer_timer > 0.0:
			return jump
			
		return idle
	
	# Allow player to move while falling	
	player.velocity.x = player.direction.x * player.move_speed
	
	return next_state
