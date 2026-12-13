class_name Player3D extends CharacterBody3D

@onready var stateMachine: StateMachine = $StateMachine
@onready var lantern: OmniLight3D = $OmniLight3D
@onready var camera: Camera3D = $Camera3D

var look_dir: Vector2
var is_running: bool

func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	self.add_to_group("player")
	stateMachine.init(self)

func _unhandled_input(event: InputEvent) -> void:
	stateMachine.process_input(event)
	
	if event is InputEventMouseMotion:
		rotate_y(-event.relative.x * 0.01)
		camera.rotate_x(-event.relative.y * 0.01)
		camera.rotation.x = clamp(camera.rotation.x, deg_to_rad(-89), deg_to_rad(89))
	
	if Input.is_action_pressed("lantern_interact") and lantern.light_energy > 0:
		lantern.light_energy = 0
	elif Input.is_action_pressed("lantern_interact") and lantern.light_energy == 0:
		lantern.light_energy = 10

func _physics_process(delta: float) -> void:
	stateMachine.process_physics(delta)
	move_and_slide()

func _process(delta: float) -> void:
	stateMachine.process(delta)
