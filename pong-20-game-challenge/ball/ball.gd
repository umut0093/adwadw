extends RigidBody2D
class_name Ball

@export_group("UI References")
@export var velocity_label: RichTextLabel
@export var start_button: Button        
@export var start_overlay: ColorRect     
@export var start_text: RichTextLabel    
@export var reset_ball_button: Button
@export var hide_button: Button

@export_group("Physics Settings")
@export var min_speed: float = 400.0
@export var max_speed: float = 1000.0
@export var speed_boost: float = 50.0

var is_game_started = false
var _needs_reset = false

#Hi
func _ready() -> void:
	set_multiplayer_authority(1)
	
	contact_monitor = true
	max_contacts_reported = 4
	body_entered.connect(_on_body_entered)
	
	# Prevent buttons from stealing 'Space' bar focus
	if start_button:
		start_button.toggled.connect(_on_button_toggled)
		start_button.button_pressed = Save.hey 
		start_button.focus_mode = Control.FOCUS_NONE
	
	if reset_ball_button:
		reset_ball_button.pressed.connect(reset_ball)
		reset_ball_button.focus_mode = Control.FOCUS_NONE

	update_ui_visibility()
	
	if is_multiplayer_authority() and Save.hey:
		start_game_sync.rpc()
	else:
		freeze = true 

func _physics_process(_delta: float) -> void:
	if is_multiplayer_authority():
		linear_damp = 0
	
	if velocity_label:
		velocity_label.text = "Velocity %s m/s" % int(linear_velocity.length())

func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	if _needs_reset:
		# Marker2D's global coordinates for accurate placement
		var spawn_point = get_parent().get_node_or_null("BallSpawn")
		if spawn_point:
			state.transform.origin = spawn_point.global_position
		
		# Kill all existing movement energy
		state.linear_velocity = Vector2.ZERO
		state.angular_velocity = 0
		return 

	if not is_multiplayer_authority(): return
	
	if is_game_started:
		var current_speed = state.linear_velocity.length()
		if current_speed > 0:
			if current_speed < min_speed:
				state.linear_velocity = state.linear_velocity.normalized() * min_speed
			elif current_speed > max_speed:
				state.linear_velocity = state.linear_velocity.normalized() * max_speed
		
		if abs(state.linear_velocity.x) <15.0:
			var random = randf()
			if random > 0.5:
				state.linear_velocity.x = 100.0
				position.x += 100.0
			else:
				state.linear_velocity.x = -100.0
				position.x += -100.0
			
			#state.linear_velocity.x = -100.0 if randf() > 0.49 else 100.0
			#position.x += -100.0 if randf() > 0.49 else 100.0

func _on_body_entered(_body: Node) -> void:
	if not is_multiplayer_authority(): return
	apply_central_impulse(linear_velocity.normalized() * speed_boost)

func _input(event: InputEvent):
	if not is_game_started and (event.is_action_pressed("ui_accept") or (event is InputEventMouseButton and event.is_pressed())):
		start_game_sync.rpc()

@rpc("any_peer", "call_local", "reliable")
func start_game_sync():
	_needs_reset = false 
	is_game_started = true
	
	set_deferred("freeze", false) 
	set_deferred("sleeping", false)
	
	await get_tree().physics_frame 
	
	if is_multiplayer_authority():
		start_ball()
		
	if start_overlay: start_overlay.hide()
	if start_text: start_text.hide()

func start_ball():
	var direction = Vector2.RIGHT if randf() > 0.5 else Vector2.LEFT
	var random_angle = randf_range(-PI/4, PI/4) 
	var launch_vec = direction.rotated(random_angle) * min_speed
	linear_velocity = launch_vec
	apply_central_impulse(launch_vec * 0.1) 

func reset_ball():
	reset_game_sync.rpc()

@rpc("any_peer", "call_local", "reliable")
func reset_game_sync():
	is_game_started = false
	_needs_reset = true 
	
	freeze = false 
	sleeping = false
	
	await get_tree().physics_frame
	await get_tree().physics_frame
	
	set_deferred("freeze", true)
	update_ui_visibility()

func _on_button_toggled(toggled_on: bool):
	Save.hey = toggled_on
	Save.save_data()
	hide_button.text = "Toggled %s" % Save.hey
	update_ui_visibility()

func update_ui_visibility():
	var should_hide = Save.hey or is_game_started
	if start_overlay: start_overlay.visible = not should_hide
	if start_text: start_text.visible = not should_hide
	hide_button.text = "Toggled %s" % Save.hey


func _draw() -> void:
	draw_circle(Vector2.ZERO, 60, Color.WHITE)
