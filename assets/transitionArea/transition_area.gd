class_name TransitionArea extends Area2D

@export_file var transition_to: String
@export var transition_pos: Vector2

func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		Global.change_scene(transition_pos, transition_to)
