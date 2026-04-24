extends CharacterBody2D

@export var ball: RigidBody2D
@export var speed = 400.0
@export var reaction_time = 0.215 

var target_y = 0.0
var reaction_timer = 0.0


func _ready():
	Difficulty()

func _physics_process(delta):
	if ball and not ball.sleeping:
		# Reaction delay logic
		reaction_timer += delta
		if reaction_timer >= reaction_time:
			target_y = ball.global_position.y
			reaction_timer = 0.0
		
		var diff = target_y - global_position.y
		
		if abs(diff) > 15:
			velocity.y = move_toward(velocity.y, sign(diff) * speed, speed * delta * 10)
		else:
			velocity.y = move_toward(velocity.y, 0, speed * delta * 10)
			
		move_and_slide()
		global_position.y = clampf(global_position.y, 64, 720 - 64)


func Difficulty():
	if Save.difficulty == 1:
		speed = 300
		print("Easy")
		reaction_time = 0.300
		$Sprite2D.texture=ResourceLoader.load("res://assets/GreenCube.png")
	if Save.difficulty == 2:
		speed = 400
		print("Medium")
		reaction_time = 0.250
		$Sprite2D.texture=ResourceLoader.load("res://assets/MediumCube.png")
	if Save.difficulty == 3:
		speed = 500
		print("Hard")
		reaction_time = 0.200
		$Sprite2D.texture=ResourceLoader.load("res://assets/AngryCube.png")
	if Save.difficulty == 4:
		speed = 600
		reaction_time = 0.180
		print("Nightmare")
		$Sprite2D.texture=ResourceLoader.load("res://assets/NightmareCube.png")
