class_name Mino3D extends CharacterBody3D

@export var idle_state: State
@export var hunt_state: State
@export var wander_state: State
@export var search_state: State

@onready var stateMachine: StateMachine = $StateMachine
@onready var raycast3d: RayCast3D = $RayCast3D
@onready var raycast_update_timer: Timer = $RayCast3D/Timer
@onready var aggro_timer: Timer = $AggroTimer
@onready var search_area: Area3D = $SearchArea
@onready var wall_collider: RayCast3D = $wall_collider
var lantern_state: bool
var has_target: bool = false

func _ready() -> void:
	stateMachine.init(self)
	SignalBus.lantern_state.connect(update_lantern_state)

func _unhandled_input(event: InputEvent) -> void:
	stateMachine.process_input(event)

func _physics_process(delta: float) -> void:
	stateMachine.process_physics(delta)
	move_and_slide()
	

func _process(delta: float) -> void:
	stateMachine.process(delta)
	if get_tree().get_first_node_in_group("player").is_running:
		stateMachine.change_state(search_state)
	elif raycast3d.get_collider() is Player3D and lantern_state:
		aggro_timer.start(3)
	move_and_slide()

func update_lantern_state(state: bool):
	lantern_state = state

func _on_timer_timeout() -> void:
	raycast3d.target_position = get_tree().get_first_node_in_group("player").position - self.position

func _on_idle_timer_timeout() -> void:
	if has_target == false:
		stateMachine.change_state(wander_state)
	elif has_target:
		stateMachine.change_state(hunt_state)

func _on_aggro_timer_timeout() -> void:
	if raycast3d.get_collider() is Player3D and lantern_state:
		stateMachine.change_state(hunt_state) 

func _on_search_area_body_entered(body: Node3D) -> void:
	if body is Player3D and (lantern_state || body.is_running):
		has_target = true
		stateMachine.change_state(hunt_state)

func _on_search_area_body_exited(body: Node3D) -> void:
	if body is Player3D and lantern_state == false:
		has_target = false
		stateMachine.change_state(idle_state)
