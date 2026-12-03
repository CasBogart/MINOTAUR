class_name Mino2DIdle extends State

func enter():
	# on entry, set velocity to zero
	parent.velocity = Vector2(0, 0)

func exit():
	pass

func process_input(_event: InputEvent) -> State:
	return

func process_physics(_delta) -> State:
	return

func process(_delta) -> State:
	return
