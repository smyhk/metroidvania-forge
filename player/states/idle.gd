class_name PlayerStateIdle extends PlayerState


# What happens when the state is initialized?
func init() -> void:
	pass


# What happens when we enter this state?
func enter() -> void:
	# play animation
	pass


# What happens when we exit this state?
func exit() -> void:
	pass


# What happens when input is pressed?
func handle_input(event: InputEvent) -> PlayerState:
	if event.is_action_pressed("jump"):
		return jump
		
	return next_state


# What happens each tick in this state?
func process(_delta: float) -> PlayerState:
	if player.direction.x != 0.0:
		return run
	elif player.direction.y > 0.5:
		return crouch
		
	return next_state


# What happens each physics_process tick in this state?
func physics_process(_delta: float) -> PlayerState:
	player.velocity.x = 0.0
	if player.is_on_floor() == false:
		return fall

	return next_state
