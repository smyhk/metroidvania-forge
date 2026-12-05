class_name PlayerStateIdle extends PlayerState


# Whap happens when the state is initialized?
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
func handle_input(_event: InputEvent) -> PlayerState:
	return next_state


# What happens each tick in this state?
func process(_delta: float) -> PlayerState:
	if player.direction.x != 0.0:
		return run
		
	return next_state


# What happens each physics_process tick in this state?
func physics_process(_delta: float) -> PlayerState:
	player.velocity.x = 0.0
	return next_state
