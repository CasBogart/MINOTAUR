class_name Player3DWalk extends State

@export var idle_state: State

@export var walk_speed: int
@export var run_speed: int

func enter():
	pass

func exit():
	pass

func process_input(_event):
	return

func process_physics(_delta):
	var current_speed = walk_speed
	
	if Input.is_action_pressed("run"):
		parent.is_running = true
		current_speed = run_speed
	else:
		parent.is_running = false
		current_speed = walk_speed
	
	var input_dir = Input.get_vector("move_left", "move_right", "move_up", "move_down").normalized()
	var direction = (parent.transform.basis * Vector3(input_dir.x, 0, input_dir.y))
	
	if direction:
		parent.velocity.x = move_toward(parent.velocity.x, direction.x * current_speed, 0.5)
		parent.velocity.z = move_toward(parent.velocity.z, direction.z * current_speed, 0.5)
	elif (parent.velocity.x or parent.velocity.z):
		parent.velocity.x = move_toward(parent.velocity.x, 0, 0.25)
		parent.velocity.z = move_toward(parent.velocity.z, 0, 0.25)
	else:
		return idle_state

func process(_delta):
	return null
