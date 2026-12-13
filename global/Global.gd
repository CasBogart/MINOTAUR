extends Node

@warning_ignore("shadowed_global_identifier") # i don't remember adding this???
@onready var char = preload("res://entities/player/player.tscn")

func _ready():
	pass
	#await get_tree().current_scene.ready
	#player_inst(Vector2(120, 90))

func player_inst(pos: Vector2):
	# get an instance of the preload
	var charinst = char.instantiate()
	# set position to input pos
	charinst.position = pos
	# add as child
	get_tree().get_current_scene().call_deferred("add_child", charinst)

func change_scene(destination_pos: Vector2, destination: String):
	# THANK YOUUUU REDDIT DINO_TRON IM ABOUT TO KISS YOU WITH TOUNGE
	get_tree().get_first_node_in_group("player").queue_free()
	get_tree().change_scene_to_file.call_deferred(destination)
	await get_tree().scene_changed
	player_inst.call_deferred(destination_pos)
