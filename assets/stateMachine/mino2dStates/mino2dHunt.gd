class_name Mino2DHunt extends State

@export var idle_state: State
@export var wander_state: State

@export var run_speed: int

func enter(): # What the state does when it is entered
	pass

func exit(): # What the state does when it is exited
	pass

func process_input(_event: InputEvent) -> State: # Handles input events
	return null

func process_physics(_delta) -> State: # Updates every physics tick
	return null

func process(delta) -> State: # Updates every frame
	var direction = parent.position.direction_to(get_tree().get_first_node_in_group("player").position).normalized()
	parent.velocity = direction * run_speed * delta
	
	if parent.has_target == false:
		return idle_state
	
	return null
