class_name Player extends CharacterBody2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _physics_process(_delta: float) -> void:
	velocity.x = 0
	
	if Input.is_action_pressed("move_left"):
		velocity.x = -100.0
	elif Input.is_action_pressed("move_right"):
		velocity.x = 100

	velocity.y = velocity.y + (980 * _delta)
	
	move_and_slide()
	
	pass
