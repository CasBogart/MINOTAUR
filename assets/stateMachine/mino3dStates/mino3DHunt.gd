class_name Mino3DHunt extends State

@export var idle_state: State
@export var run_speed: int

func enter():
	pass

func exit():
	pass

func process(delta) -> State:
	var direction = parent.position.direction_to(get_tree().get_first_node_in_group("player").position).normalized()
	parent.velocity = direction * run_speed * delta
	
	if parent.has_target == false:
		return idle_state
	
	return

func process_input(_event: InputEvent) -> State:
	return

func process_physics(_delta) -> State:
	return
