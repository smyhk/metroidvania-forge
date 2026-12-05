class_name Player extends CharacterBody2D

#region /// Export Variables
@export var move_speed: float = 150.0
#endregion

#region /// State Machine Varialbes
var states: Array[PlayerState]
var current_state: PlayerState:
	get: return states.front()
var previous_state: PlayerState:
	get: return states[1]
#endregion

#region /// Standard Variables
var direction: Vector2 = Vector2.ZERO
var gravity: float = 980
#endregion


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	initialize_states()


func _unhandled_input(event: InputEvent) -> void:
	change_state(current_state.handle_input(event))


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	update_direction()
	change_state(current_state.process(_delta))


func _physics_process(_delta: float) -> void:
	# Set the gravity on the player
	velocity.y += gravity * _delta
	
	move_and_slide()
	
	change_state(current_state.physics_process(_delta))


func initialize_states() -> void:
	states = []
	
	# gather all the states
	for c in $States.get_children():
		if c is PlayerState:
			states.append(c)
			c.player = self
		pass
	
	if states.size() == 0:
		return
	
	# initialize all states
	for state in states:
		state.init()
	
	# set the first state
	change_state(current_state)
	current_state.enter()
	$Label.text = current_state.name


func change_state(new_state: PlayerState) -> void:
	if new_state == null:
		return
	elif new_state == current_state:
		return
	
	if current_state:
		current_state.exit()
	
	states.push_front(new_state)
	current_state.enter()
	states.resize(3)
	$Label.text = current_state.name


func update_direction() -> void:
	# var previous_direction: Vector2 = direction
	var x_axis = Input.get_axis("move_left", "move_right")
	var y_axis = Input.get_axis("move_up", "move_down")
	direction = Vector2(x_axis, y_axis)
