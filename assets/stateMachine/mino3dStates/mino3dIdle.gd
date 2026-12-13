class_name Mino3DIdle extends State

func enter():
	parent.velocity = Vector3(0, 0, 0)

func exit():
	pass

func process(_delta) -> State:
	return

func process_input(_event: InputEvent) -> State:
	return

func process_physics(_delta) -> State:
	return
