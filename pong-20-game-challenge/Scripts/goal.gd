extends Area2D

@export_range(1, 2) var player_goal_index: int = 1
@export var score_label: RichTextLabel 

var can_score = true

func _ready() -> void:
	body_entered.connect(_on_goal_body_entered)
	Save.load_data()
	update_ui()

func _on_goal_body_entered(body: Node2D) -> void:
	# Only the host processes scoring
	if not is_multiplayer_authority() or not can_score: return
	
	if body is Ball:
		set_deferred("can_score", false) 
		
		if player_goal_index == 1:
			Save.score1 += 1
		else:
			Save.score2 += 1
		
		Save.save_data()
		# Sync both scores to keep everyone aligned
		sync_score_and_reset.rpc(Save.score1, Save.score2, body.get_path())
		
		await get_tree().create_timer(2.0).timeout
		can_score = true

@rpc("any_peer", "call_local", "reliable")
func sync_score_and_reset(s1: int, s2: int, ball_path: NodePath):
	Save.score1 = s1
	Save.score2 = s2
	update_ui()
	
	var ball = get_node_or_null(ball_path)
	if ball and ball.has_method("reset_ball"):
		ball.reset_ball()

func update_ui():
	if score_label:
		var display_score = Save.score1 if player_goal_index == 1 else Save.score2
		score_label.text = "Player %s Score: %s" % [player_goal_index, display_score]
