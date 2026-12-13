class_name Minotaur2D extends CharacterBody2D

@export var idle_state: State
@export var hunt_state: State
@export var wander_state: State
@export var search_state: State

@onready var stateMachine: StateMachine = $StateMachine # locate state machine
@onready var raycast2d: RayCast2D = $RayCast2D
@onready var wall_collider: RayCast2D = $wallCollider
@onready var raycast_update_timer: Timer = $RayCastUpdateTimer
@onready var search_area: Area2D = $SearchArea
@onready var aggro_timer: Timer = $AggroTimer

var lantern_state: bool = false
var has_target: bool = false

func _ready():
	stateMachine.init(self)
	SignalBus.lantern_state.connect(update_lantern_state)

func _unhandled_input(event: InputEvent) -> void:
	stateMachine.process_input(event)

func _physics_process(delta: float) -> void:
	stateMachine.process_physics(delta)

func _process(delta: float) -> void:
	stateMachine.process(delta)
	move_and_slide()
	
	if get_tree().get_first_node_in_group("player").is_running:
		stateMachine.change_state(search_state)
	elif raycast2d.get_collider() is Player and lantern_state:
		aggro_timer.start(5)

func _on_ray_cast_update_timer_timeout() -> void:
	raycast2d.target_position = get_tree().get_first_node_in_group("player").position - self.position

func _on_search_area_body_entered(body: Node2D) -> void:
	if body is Player and (lantern_state || body.is_running):
		has_target = true
		stateMachine.change_state(hunt_state)

func _on_search_area_body_exited(body: Node2D) -> void:
	if body is Player and lantern_state == false:
		has_target = false
		stateMachine.change_state(idle_state)

func update_lantern_state(state: bool):
	lantern_state = state

func _on_timer_timeout() -> void:
	if has_target == false:
		stateMachine.change_state(wander_state)
	elif has_target:
		stateMachine.change_state(hunt_state)

func _on_aggro_timer_timeout() -> void:
	if raycast2d.get_collider() is Player and lantern_state:
		stateMachine.change_state(hunt_state) 
