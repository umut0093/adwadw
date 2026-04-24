extends RigidBody2D
class_name Balls


@onready var rigid_body_2d: RigidBody2D = $"."
@onready var velocity_speed_rich_text_label: RichTextLabel = $"../CanvasLayer/VelocitySpeedRichTextLabel"
@onready var button: Button = $"../CanvasLayer/Button"

@onready var start_color_rect: ColorRect = $"../CanvasLayer/StartColorRect"
@onready var start_text_label: RichTextLabel = $"../CanvasLayer/StartColorRect/RichTextLabel"






@export var target_velocity = Vector2(200, 200)
@export var min_speed : float
@export var max_speed : float
@export var speed_boost : float

var speed = 400
var test = false
var toggled: bool

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	linear_velocity = Vector2(1, 1).normalized() * speed
	contact_monitor = true
	max_contacts_reported = 4
	body_entered.connect(_on_body_entered)
	button.text = "Toggled %s" % Save.hey
	checking()
	
	if Save.hey:
		test = true
		start_ball()
	else:
		rigid_body_2d.sleeping = true
	
	


@warning_ignore("unused_parameter")
func _physics_process(delta: float) -> void:
	linear_damp = 0
	#print("Ball Speed: ", linear_velocity.length())
	velocity_speed_rich_text_label.text = "Velocity %s m/s" % int(linear_velocity.length())

func _integrate_forces(state):
	var current_speed = state.linear_velocity.length()
	
	if current_speed > 0:
		if current_speed < min_speed:
			state.linear_velocity = linear_velocity.normalized() * min_speed
		
		if current_speed > max_speed:
			state.linear_velocity = linear_velocity.normalized() * max_speed


@warning_ignore("unused_parameter")
func _on_body_entered(body: Node) -> void:
	var direction = linear_velocity.normalized()
	apply_central_impulse(direction * speed_boost)
	#print("Speed boosted")

func _input(event: InputEvent):
	if not test and (event.is_action_pressed("jump") or event.is_action_pressed("click")):
		test = true
		print("Hi")
		#set_process_input(false)
		#print(rigid_body_2d.sleeping)
		start_ball()
		start_color_rect.hide()
		start_text_label.hide()
		print(Save.hey)

func start_ball():
	rigid_body_2d.sleeping = false
	var random_angle = randf_range(0, TAU)
	var launch_velocity = Vector2.RIGHT.rotated(random_angle) * min_speed
	apply_central_impulse(launch_velocity)


func _on_button_toggled(toggled_on: bool) -> void:
	Save.hey = toggled_on
	Save.save_data()
	button.text = "Toggled %s" % Save.hey
	checking()

func checking():
	start_color_rect.visible = not Save.hey
	if start_text_label:
		start_text_label.visible = not Save.hey


func _draw() -> void:
	draw_circle(Vector2.ZERO, 60, Color.WHITE)


func _on_button_2_pressed() -> void:
	rigid_body_2d.position = Vector2(576, 324)
	var random_angle = randf_range(0, TAU)
	var launch_velocity = Vector2.RIGHT.rotated(random_angle) * min_speed
	apply_central_impulse(launch_velocity)
