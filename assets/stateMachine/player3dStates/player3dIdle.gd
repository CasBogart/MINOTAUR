class_name Player3DIdle extends State

@export var walk_state: State

func enter():
	parent.velocity = Vector3(0, 0, 0)

func exit():
	pass

func process_input(_event):
	return

func process_physics(_delta):
	if Input.get_vector("move_left", "move_right", "move_up", "move_down"):
		return walk_state
	
	return null

func process(_delta):
	return null
