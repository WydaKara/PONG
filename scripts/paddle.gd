#One place for input logic
#One place for movement logic
#No shared state unless absolutely needed

extends Area2D

var active = true

@onready var cshape = $CollisionShape2D

@export var speed : int
@export var is_ai = false
@export var is_player_1 = false

var up_input = "paddle_up"
var down_input = "paddle_down"
#var ai_target_ypos = 
#var ball = get_tree().get_first_node_in_group("balls")
var ai_target_ypos = 120.0
#var move_dir = 0

func _physics_process(delta):
	if !active: return
	var direction = get_input_direction()
	#print(direction)
	move_paddle(direction, delta)
	
func _ready():
	if is_player_1 == false:#for player2/CPUAI
		up_input += "_2"
		down_input += "_2"

func get_input_direction() -> int:
	#var move_dir = 0
	var move_dir = 0
	if !is_ai:
		if Input.is_action_pressed(up_input):
			move_dir += 1
		#print("moving up")
		if Input.is_action_pressed(down_input):
			move_dir -= 1
	else:
		move_dir = get_ai_move_dir()
	return move_dir
	#print(move_dir)
		#print("moving down")
	#else:
	#	move_dir = 0
	#	print("still")
	#return get_input_direction()
	#if move_dir <= 0.0:
	#	print("moving")
	

func move_paddle(direction, delta: float):
	#if Input.is_action_pressed(up_input):
	#direction = move_dir
	if direction > 0:
		position.y -= (speed) * delta
		#paddle goes up
	#if Input.is_action_pressed(down_input):
	if direction < 0:
		position.y += (speed) * delta
		#paddle goes down
	var halfPaddleHeight = $CollisionShape2D.shape.get_rect().size.y / 2
	var bottomBorderCollide = get_viewport_rect().size.y - halfPaddleHeight
	position.y = clampf(position.y, halfPaddleHeight, bottomBorderCollide)
	#print(halfPaddleHeight)
	#position.y = clampf(sposition.y, 0, get_window().size.y)

func _on_body_entered(body: Node2D) -> void:
	if body is Ball:
		#body.bounce_from_paddle(global_position.y, (cshape.shape.get_rect().size.y)*2)
		body.bounce_from_paddle(global_position.y, cshape.shape.get_rect().size.y)
	
	pass # Replace with function body.

func get_ai_move_dir():#return 0,1,-1
	var dist_to_target = abs(ai_target_ypos - global_position.y)
	var accuracy_dist = 12.5
	
	var ball = get_tree().get_first_node_in_group("balls")
	ai_target_ypos = ball.global_position.y
	
	if (dist_to_target > accuracy_dist):
		if ai_target_ypos > global_position.y:
			return 1
		else:
			return -1
	else:
		return 0









#@export var is_player_1 = false
#
#
#var up_input = "paddle_up"
#var down_input = "paddle_down"
#
#var velocity = 0.0
#var accel = 100.0
#const max_vel = 10.0
#
#func _ready() -> void:
#	if is_player_1 == false:
#		up_input += "_2"
#		down_input += "_2"
#		print(up_input)
#		print(down_input)
#
#func _physics_process(delta: float) -> void:
#	var move_dir = 0.0
#	
#	move_dir = Input.get_axis(up_input, down_input)
#	velocity += move_dir * accel * delta
#	if move_dir == 0.0:
#		velocity = move_toward(velocity, 0.0, 2.0)
#	velocity = clampf(velocity, -max_vel, max_vel)
#	#print(velocity)
#	
#	global_position.y += velocity
#	#limit paddle movement to the game window borders
#	global_position.y = clampf(global_position.y, 0, get_window().size.y)
#	#pass
#	
#
