extends CharacterBody2D

#onready
@onready var character_body_2d: CharacterBody2D = $"."




#export
@export var speed = 400.0
@export var jump_buffer_time := 0.15 

#const
const jump_velocity := -3700.0
const gravity := 1000.0
const fall_gravity := 1500.0

# variable
var jump_buffer_counter := 0.0      



#func get_input():
	#var input_direction = Input.get_vector("left", "right", "up", "down")
	#velocity = input_direction * speed



@warning_ignore("unused_parameter")
func _physics_process(delta):
	#get_input()
	var movement = Vector2.ZERO
	
	if Input.is_action_pressed("up"):
		movement.y = -1
	elif Input.is_action_pressed("down"):
		movement.y = 1
	
	velocity = movement * speed
	move_and_slide()
	#print("Position: ", Vector2i(position))
	#global_position.y = clampf(global_position.y, 64, 720 - 64)
	#character_body_2d.position.x = 80
