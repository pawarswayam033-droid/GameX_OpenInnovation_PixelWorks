extends CharacterBody3D

@export var walk_speed := 4.0
@export var sprint_speed := 7.0
@export var rotation_speed := 1.5
@export var acceleration := 10.0
@export var friction := 8.0

@onready var ray = $RayCast3D

func _physics_process(delta):
	var move_input = 0.0
	var rotate_input = 0.0

	# Forward / Backward
	if Input.is_action_pressed("move_forward"):
		move_input -= 1
	if Input.is_action_pressed("move_backward"):
		move_input += 1

	# Rotation
	if Input.is_action_pressed("move_left"):
		rotate_input += 1
	if Input.is_action_pressed("move_right"):
		rotate_input -= 1

	# Sprint check
	var is_sprinting = Input.is_action_pressed("sprint")
	var current_speed = sprint_speed if is_sprinting else walk_speed

	# Rotate player
	rotation.y += rotate_input * rotation_speed * delta

	# Move forward direction
	var forward_dir = -transform.basis.z
	var target_velocity = forward_dir * move_input * current_speed

	velocity.x = move_toward(velocity.x, target_velocity.x, acceleration * delta)
	velocity.z = move_toward(velocity.z, target_velocity.z, acceleration * delta)

	# Friction
	if move_input == 0:
		velocity.x = move_toward(velocity.x, 0, friction * delta)
		velocity.z = move_toward(velocity.z, 0, friction * delta)

	move_and_slide()

	# 🟢 INTERACTION (E key)
	if Input.is_action_just_pressed("interact"):
		if ray.is_colliding():
			var obj = ray.get_collider()

			if obj and obj.has_method("interact"):
				obj.interact()
