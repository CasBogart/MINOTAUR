class_name Mino2DIdle extends State

@export var hunt_state: State
@export var wander_state: State

@onready var wait_timer: Timer = $Timer

func enter():
	# on entry, set velocity to zero
	wait_timer.start(1.5)
	parent.velocity = Vector2(0, 0)

func exit():
	wait_timer.stop()

func process_input(_event: InputEvent) -> State:
	return

func process_physics(_delta) -> State:
	return

func process(_delta) -> State:
	return
