class_name Mino3DWander extends State

@export var idle_state: State
@export var hunt_state: State

@export var walk_speed: int
var direction: Vector3

func enter(): # What the state does when it is entered
	direction = parent.position.direction_to(get_tree().get_first_node_in_group("player").position).normalized() + Vector3(randf_range(-0.5, 0.5), randf_range(-0.5, 0.5), randf_range(-0.5, 0.5))
	parent.wall_collider.target_position = direction * 50

func exit(): # What the state does when it is exited
	return

func process_input(_event: InputEvent) -> State: # Handles input events
	return null

func process_physics(_delta) -> State: # Updates every physics tick
	return null

func process(delta) -> State: # Updates every frame
	parent.velocity = direction * walk_speed * delta
	
	if parent.has_target:
		return hunt_state
	elif parent.wall_collider.get_collider() is not Player3D and (parent.wall_collider.target_position - parent.position) < Vector3(5,5,5):
		return idle_state
	
	return null
