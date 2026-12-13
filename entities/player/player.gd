class_name Player extends CharacterBody2D

@onready var stateMachine: StateMachine = $StateMachine # locate state machine
@onready var lantern: PointLight2D = $Lantern
var is_running: bool = false

func _ready() -> void:
	# add to global group so that other nodes can identify
	add_to_group("player")
	stateMachine.init(self)
	
func _unhandled_input(event: InputEvent) -> void:
	# state machine offloading
	stateMachine.process_input(event)
	
	# this sucks but whateber
	if Input.is_action_just_pressed("lantern_interact") and lantern.visible == false:
		lantern.visible = true
		SignalBus.lantern_state.emit(lantern.visible)
	elif Input.is_action_just_pressed("lantern_interact") and lantern.visible == true:
		lantern.visible = false
		SignalBus.lantern_state.emit(lantern.visible)

func _physics_process(delta: float) -> void:
	# state machine offloading
	stateMachine.process_physics(delta)
	move_and_slide()

func _process(delta: float) -> void:
	# state machine offloading
	stateMachine.process(delta)
