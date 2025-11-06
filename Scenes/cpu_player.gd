extends CharacterBody2D

const SPEED = 100.0
const JUMP_VELOCITY = -200.0

var ball_node: RigidBody2D
var target_goal: Node2D
var attack_range: float = 30.0

func _ready():
	find_ball()
	setup_goal_target()

func _physics_process(delta):
	if ball_node and is_instance_valid(ball_node):
		chase_and_attack_ball()
	else:
		find_ball()
		return
	move_and_slide()

func find_ball():
	# Buscar solo entre RigidBody2D
	for node in get_tree().get_nodes_in_group("pelota"):
		if node is RigidBody2D:
			ball_node = node
			print("CPU encontró la pelota (RigidBody2D)")
			return
	
	print("ERROR: No se encontró pelota RigidBody2D en grupo 'pelota'")

func setup_goal_target():
	target_goal = get_tree().get_first_node_in_group("arco_2")

func chase_and_attack_ball():
	var ball_pos = ball_node.global_position
	var my_pos = global_position
	
	var direction_to_ball = (ball_pos - my_pos).normalized()
	
	if my_pos.distance_to(ball_pos) < attack_range and target_goal:
		var goal_pos = target_goal.global_position
		var direction_to_goal = (goal_pos - ball_pos).normalized()
		ball_node.apply_central_impulse(direction_to_goal * 200)
	
	velocity.x = direction_to_ball.x * SPEED
	velocity.y = direction_to_ball.y * SPEED
	
	if ball_pos.y < my_pos.y - 50 and is_on_floor():
		velocity.y = JUMP_VELOCITY
