	open_position = global_position + Vector3(0, 0, slide_distance)

	# connect signals
	area.body_entered.connect(_on_body_entered)
	area.body_exited.connect(_on_body_exited)


func _process(delta):
	var target = open_position if is_open else closed_position
	global_position = global_position.lerp(target, delta * slide_speed)

	# interaction check
	if player_in_range and Input.is_action_just_pressed("interact"):
		interact()


func _on_body_entered(body):
	if body.is_in_group("player"):
		player_in_range = true
		print("Player entered door area")

func _on_body_exited(body):
	if body.is_in_group("player"):
		player_in_range = false


func interact():
	var player = get_tree().get_first_node_in_group("player")

	if player.has_key:
		is_open = !is_open
	else:
		print("Door is locked!")

		print("Player entered door area")
