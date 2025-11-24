extends CharacterBody2D#

class_name Ball
var debug_mode = false

const ballspeedStart = 500
var ballspeed = ballspeedStart
var move_dir = Vector2(-1,0)
var move_direction = Vector2()
var speedPerBounce = randi_range(50, 150)

#var center_position_x = get_viewport_rect().size.x / 2.0
#var center_position_y = get_viewport_rect().size.y / 2.0
#var center_position = Vector2(center_position_x, center_position_y)
#
#on ready:
#    set initial random direction
#    normalize
#    velocity = direction * speed
#
func _ready() -> void:
	#print(center_position)
	#position = center_position
	#position = Vector2(1280/2.0 , 720/2.0)
	new_ball()
	#var randomxdirection = randf_range(-1.0, 1.0)
	#var normalisedRXD = randomxdirection.randf()
	#var randomydirection = randf_range(-1, 1)
	#var normalisedRYD = randomydirection.randf()
	#print(randomxdirection)
	#print(randomydirection)
	#move_direction = Vector2(randomxdirection, randomydirection).normalized()
	#velocity = ballspeed * move_direction
	#move_and_slide()
	#pass
func new_ball():
	position = Vector2(1280/2.0 , 720/2.0)
	var randomxdirection = randf_range(-1.0, 1.0)
	var randomydirection = randf_range(-0.5, 0.5)
	print(randomxdirection)
	print(randomydirection)
	move_direction = Vector2(randomxdirection, randomydirection).normalized()
	ballspeed = ballspeedStart
	velocity = ballspeed * move_direction
	
	pass


#each physics frame:
#    move ball by velocity
#    if collision with paddle:
#        reflect velocity horizontally
#        add angle based on hit position
#    if collision with top/bottom walls:
#        reflect velocity vertically
#    if ball passes left/right boundary:
#        emit score signal
#        reset ball


#func _on_body_entered(border):
#	move_direction *= Vector2(1, -1)

func _physics_process(delta):
	#velocity = ballspeed * move_direction
	#var collision = move_and_collide(velocity * delta)
	#if collision:
	#	move_direction *= Vector2(-1, -1)
	#if $CollisionShape2D.b
	#if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
	#	velocity = ballspeed * (move_dir*1)
	#	position += position.direction_to(get_global_mouse_position())
	#if Input.is_action_pressed("ball_control"):
	#	debug_mode = true
	if debug_mode:
		var vertical_cntrl = Input.get_axis("ball_up","ball_down")
		var horizontal_cntrl = Input.get_axis("ball_left","ball_right")
		#Input.is_action_pressed("ball_control")
		move_direction = Vector2(horizontal_cntrl,vertical_cntrl)
		#print(move_dir)
		#velocity = ballspeed * (move_dir*1)
		if move_direction.x != 0 || move_direction.y !=0:
			velocity = ballspeed * move_direction
		else:
			velocity = Vector2.ZERO
	else:
		velocity = ballspeed * move_direction
	#move_and_slide()
	#var collided = move_and_collide(velocity * delta)
	#if ballspeed < 500:
	#	ballspeed = 500
		
	var collided = move_and_slide()
	if collided:
		move_direction.y *= -1
		#move_direction.bounce(get_last_slide_collision().get_normal()).normalized()
		move_direction.bounce(get_wall_normal())

#func bounce_from_paddle(paddle_y_pos, paddle_height):
#	var new_move_direction_y = (global_position) 
#	pass
func bounce_from_paddle(paddle_y_pos, paddle_height):
	var new_move_direction_y = (global_position.y - paddle_y_pos) / (paddle_height/2.0)
	move_direction.y = new_move_direction_y
	move_direction.x *= -1
	ballspeed += speedPerBounce
	
	#var bounceX = -1
	#var bounceY = randf_range(-1, 1)
	##move_direction = move_direction * Vector2(bounceX, bounceY)
	#move_direction.x *= bounceX
	#move_direction.y *= bounceY
	#ballspeed *= randf_range(0.5, 1.5)
