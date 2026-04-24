extends Node2D


const paddle_scene: PackedScene = preload("res://Player/Player.tscn")


func _ready() -> void:
	var index = 0
	for i in GameManager.Players:
		var current_player = paddle_scene.instantiate()
		current_player.name = str(GameManager.Players[i].id)
		add_child(current_player)
		for spawn in get_tree().get_nodes_in_group("PlayerSpawns"):
			
			if spawn.name == str(index):
				
				current_player.global_position = spawn.global_position
		index += 1

	
