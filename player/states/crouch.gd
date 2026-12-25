class_name PlayerStateCrouch extends PlayerState

@export var deceleration_rate: float = 10.0


# What happens when the state is initialized?
func init() -> void:
	pass


# What happens when we enter this state?
func enter() -> void:
	# play animation
	player.collision_stand.disabled = true
	player.collision_crouch.disabled = false
	
	player.sprite.scale.y = 0.625
	player.sprite.position.y = -15.0


# What happens when we exit this state?
func exit() -> void:
	player.collision_stand.disabled = false
	player.collision_crouch.disabled = true
	
	player.sprite.scale.y = 1.0
	player.sprite.position.y = -24.0


# What happens when input is pressed?
func handle_input(event: InputEvent) -> PlayerState:
	if event.is_action_pressed("jump"):
		if player.one_way_platform_ray_cast.is_colliding():
			player.position.y += 4.0
			return fall

		return jump
		
	return next_state


# What happens each tick in this state?
func process(_delta: float) -> PlayerState:
	if player.direction.y <= 0.5:
		return idle
		
	return next_state


# What happens each physics_process tick in this state?
func physics_process(delta: float) -> PlayerState:
	player.velocity.x -= player.velocity.x * deceleration_rate * delta
	#if player.is_on_floor() == false:
		#return fall

	return next_state
