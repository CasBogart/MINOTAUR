class_name Minotaur2D extends CharacterBody2D

# export other states

@onready var stateMachine: StateMachine = $StateMachine # locate state machine
@onready var raycast2d: RayCast2D = $RayCast2D
@onready var raycast_update_timer: Timer = $RayCastUpdateTimer
@onready var search_area: Area2D = $SearchArea

var lantern_state: bool = false

func _ready():
	stateMachine.init(self)
	SignalBus.lantern_state.connect(update_lantern_state)

func _unhandled_input(event: InputEvent) -> void:
	stateMachine.process_input(event)

func _physics_process(delta: float) -> void:
	stateMachine.process_physics(delta)

func _process(delta: float) -> void:
	stateMachine.process(delta)
	
	if raycast2d.get_collider() is Player and lantern_state:
		#StateMachine.change_state(whatever)
		pass

func _on_ray_cast_update_timer_timeout() -> void:
	raycast2d.target_position = get_tree().get_first_node_in_group("player").position - self.position

func _on_search_area_body_entered(body: Node2D) -> void:
	if body is Player and body.velocity > 0:
		#StateMachine.change_state(whatever)
		print("blehhhh")

func _on_search_area_body_exited(_body: Node2D) -> void:
	pass

func update_lantern_state(state: bool):
	lantern_state = state
