extends CharacterBody2D

@export var speed = 500
@export var goal_velocity: Vector2

@onready var multiplayer_synchronizer: MultiplayerSynchronizer = $MultiplayerSynchronizer

func _ready():
	multiplayer_synchronizer.set_multiplayer_authority(str(name).to_int())

func _physics_process(_delta):
	if multiplayer.multiplayer_peer == null:
		return 
	if multiplayer_synchronizer.get_multiplayer_authority() != multiplayer.get_unique_id():
		velocity = goal_velocity
		move_and_slide()
		return
	
	var movement = Vector2.ZERO
	
	if Input.is_action_pressed("up"):
		movement.y = -1
	elif Input.is_action_pressed("down"):
		movement.y = 1
	
	velocity = movement * speed
	goal_velocity = velocity
	
	move_and_slide()
	
	
