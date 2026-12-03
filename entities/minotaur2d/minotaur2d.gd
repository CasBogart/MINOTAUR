class_name Minotaur2D extends CharacterBody2D

@onready var stateMachine: StateMachine = $StateMachine # locate state machine
@onready var raycast2d: RayCast2D = $RayCast2D

func _ready():
	await Global.ready
	raycast2d.target_position = get_tree().get_first_node_in_group("player").position
