extends Control

@onready var host_button: Button = $HostButton
@onready var join_button: Button = $JoinButton
@onready var start_server_button: Button = $StartServerButton
@onready var line_edit: LineEdit = $LineEdit
@onready var copy_clipboard_button: Button = $CopyClipboardButton
@onready var label: Label = $Label



const MAX_PLAYER = 6

var peer

@export var address = "127.0.0.1"
@export var port = 8080



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	multiplayer.peer_connected.connect(on_peer_connected)
	multiplayer.peer_disconnected.connect(on_peer_disconnected)
	multiplayer.connected_to_server.connect(on_connected_to_server)
	multiplayer.connection_failed.connect(on_connection_failed)
	multiplayer.server_disconnected.connect(on_server_disconnected)




@warning_ignore_start("INT_AS_ENUM_WITHOUT_MATCH", "INT_AS_ENUM_WITHOUT_CAST")
func _on_host_button_pressed() -> void:
	peer = ENetMultiplayerPeer.new()
	var error = peer.create_server(port)
	if error != OK:
		print('cannot host' + str(error))
		return
	
	peer.get_host().compress(ENetConnection.COMPRESS_RANGE_CODER)
	
	multiplayer.set_multiplayer_peer(peer)
	print("waiting for other player")
	send_player_info(line_edit.text, multiplayer.get_unique_id())
	
	print(IP.resolve_hostname(str(OS.get_environment("COMPUTERNAME")),1))
	label.text = "Server Hosted"


func _on_join_button_pressed() -> void:
	peer = ENetMultiplayerPeer.new()
	peer.create_client(line_edit.text, port)
	peer.get_host().compress(ENetConnection.COMPRESS_RANGE_CODER)
	multiplayer.set_multiplayer_peer(peer)
	#print(IP.resolve_hostname(str(OS.get_environment("COMPUTERNAME")),1))
	


func _on_start_server_button_pressed() -> void:
	start_game.rpc()
	
@rpc("any_peer", "call_local")
func start_game():
	get_tree().change_scene_to_file("res://2Player/Scenes/2Player.tscn")
	#var scene = load("res://2Player/Scenes/2Player.tscn").instantiate()
	#get_tree().root.add_child(scene)
	#hide()
	

func on_peer_connected(id):
	print('player connected' + str(id))
	label.text = "Player connected"


func on_peer_disconnected(id):
	print('player disconnected' + str(id))
	if GameManager.Players.has(id):
		GameManager.Players.erase(id)
	
	var player_node = get_tree().root.find_child(str(id), true, false)
	if player_node:
		player_node.queue_free()



func on_connected_to_server():
	send_player_info.rpc_id(1, line_edit.text, multiplayer.get_unique_id())



func on_connection_failed():
	print('Couldnt Connect')

func on_server_disconnected():
	print("Server shutdown oopsies :D")
	multiplayer.multiplayer_peer = null
	GameManager.Players.clear()
	get_tree().change_scene_to_file("res://Scene/main.tscn")


@warning_ignore("shadowed_variable_base_class")
@rpc("any_peer")
func send_player_info(name, id):
	if !GameManager.Players.has(id):
		GameManager.Players[id] = {
			"name": name,
			"id": id
		}
	
	
	if multiplayer.is_server():
		for i in GameManager.Players:
			send_player_info.rpc(GameManager.Players[i].name, i)


func _on_back_button_pressed() -> void:
	if multiplayer.multiplayer_peer:
		multiplayer.multiplayer_peer.close()
	get_tree().change_scene_to_file("res://Scene/main.tscn")


func _on_copy_clipboard_button_pressed() -> void:
	var host = ""
	if OS.has_environment("COMPUTERNAME"):
		host = OS.get_environment("COMPUTERNAME")
	elif OS.has_environment("HOSTNAME"):
		host = OS.get_environment("HOSTNAME")

	if host != "":
		var ip = IP.resolve_hostname(host, 1)
		DisplayServer.clipboard_set(ip)
		print("Copied IP "+ ip)
		copy_clipboard_button.text = "Copy IP Success"
		copy_clipboard_button.modulate = Color.HOT_PINK
