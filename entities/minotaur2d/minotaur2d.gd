class_name Minotaur2D extends CharacterBody2D

var lantern_state: bool = false

@onready var stateMachine: StateMachine = $StateMachine # locate state machine
@onready var raycast2d: RayCast2D = $RayCast2D
@onready var raycast_update_timer: Timer = $RayCastUpdateTimer

func _ready():
	SignalBus.lantern_state.connect(update_lantern_state)

func _process(_delta: float) -> void:
	pass

func _on_ray_cast_update_timer_timeout() -> void:
	raycast2d.target_position = get_tree().get_first_node_in_group("player").position - self.position

func update_lantern_state(state: bool):
	lantern_state = state
