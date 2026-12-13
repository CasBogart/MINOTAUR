class_name Mino3DSearch extends State

@export var idle_state: State
@export var hunt_state: State

@export var search_speed: int
var direction: Vector3

func enter():
	direction = parent.position.direction_to(get_tree().get_first_node_in_group("player").position).normalized()
	parent.wall_collider.target_position = direction * 50

func exit():
	pass

func process_input(_event: InputEvent) -> State:
	return

func process_physics(_delta) -> State:
	return

func process(delta) -> State:
	parent.velocity = direction * search_speed * delta
	
	if parent.has_target:
		return hunt_state
	elif parent.wall_collider.get_collider() is not Player3D and (parent.wall_collider.target_position - parent.position) < Vector3(5,5,5):
		return idle_state
		
	return
