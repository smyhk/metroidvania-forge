@icon("res://player/states/state.svg")
class_name PlayerState extends Node

var player: Player
var next_state: PlayerState

#region /// state references
# reference to all other states
#endregion


# Whap happens when the state is initialized?
func init() -> void:
	print("init! ", name)
	pass


# What happens when we enter this state?
func enter() -> void:
	print("enter! ", name)
	pass


# What happens when we exit this state?
func exit() -> void:
	print("exit! ", name)
	pass


# What happens when input is pressed?
func handle_input(_event: InputEvent) -> PlayerState:
	print("input! ", name)
	return next_state


# What happens each tick in this state?
func process(_delta: float) -> PlayerState:
	return next_state


# What happens each physics_process tick in this state?
func physics_process(_delta: float) -> PlayerState:
	return next_state
