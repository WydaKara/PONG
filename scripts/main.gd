extends Node2D

#extends MeshInstance2D
@onready var ball = $ball
@onready var paddle = $paddle
@onready var paddle2 = $paddle2
@onready var l2d = $BallMovementLine2D
#var score = 0
var score_right = 0
var score_left = 0

var game_area_size = Vector2(1280, 720)

func _process(delta: float) -> void:
	#ball.new_ball()
	#var test_point = [Vector2(200,300), Vector2(300,500),Vector2(1000,1000)]
	#update_l2d(test_point)
	
	if Input.is_action_just_pressed("quit"):
		get_tree().quit()
	if Input.is_action_just_pressed("reset"):
		get_tree().reload_current_scene()
	if Input.is_action_just_pressed("ball_control"):
		ball.debug_mode = !ball.debug_mode
		paddle.active = !ball.debug_mode
	if $HUD/PlayerScore.text == "5":
		$HUD/Player1Wins.visible = true
		$ball.ballspeed = 0
	if $HUD/CPUScore.text == "5":
		$HUD/Player2Wins.visible = true
		$ball.ballspeed = 0
	

func _draw() -> void:
	var line_start = Vector2(game_area_size.x / 2.0, 0)
	var line_end = Vector2(game_area_size.x / 2.0 , 720)
	#draw_line(line_start, line_end, Color.RED, 8.0)
	draw_dashed_line(line_start, line_end, Color.WHITE, 8.0, 12.0, false)
	#pass


func _on_score_left_body_entered(body: Node2D) -> void:
	#var score_right = 0
	if body == $ball:
		score_right +=1
		#score +=1
		$HUD/CPUScore.text = str(score_right)
		#$ball.position = Vector2(1280/2.0 , 720/2.0)
		#$ball.move_direction *= Vector2(randf_range(-1.0,1.0), randf_range(-0.5, 0.5))
		#$ball.ballspeed = 500
		#$ball.velocity = $ball.move_direction * $ball.ballspeed
		#$ball.queue_free()
		#l2d.clear_points()
		$ball.new_ball()
		#l2d.clear_points()
		#$ball.ballspeed = $ball.ballspeedStart
	pass # Replace with function body.


func _on_score_right_body_entered(body: Node2D) -> void:
	#var score_left = 0
	if body == $ball:
		score_left +=1
		$HUD/PlayerScore.text = str(score_left)
		#$ball.position = Vector2(1280/2.0 , 720/2.0)
		#$ball.move_direction *= Vector2(randf_range(-1.0,1.0), wwrandf_range(-1,1)).normalized()
		#$ball.ballspeed = 500
		
		#$ball.queue_free()
		#l2d.clear_points()
		$ball.new_ball()
		#l2d.clear_points()
		#$ball.ballspeed = $ball.ballspeedStart
	pass # Replace with function body.


func _on_ball_timer_timeout() -> void:
	#$ball.new_ball()
	#get_tree().reload_current_scene()
	pass # Replace with function body.
	
#func update_l2d(points):
	#l2d.clear_points()
	#l2d.global_position = ball.global_position
	#for point in points:
		#var localised_point = l2d.to_local(point)
		#l2d.add_point(localised_point)
	pass
