class_name InteractionArea extends Area2D

# fix this up further when you get the chance

@onready var resource = load("res://dialogue/dialogue.dialogue")

func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		DialogueManager.show_dialogue_balloon(resource, self.name)
		# this should prob be abstracted but not my problem rn
		for child in get_children():
			queue_free()
			# call whatever signal needs to be called

func _on_body_exited(_body: Node2D) -> void:
	self.set_deferred("monitoring", false)
