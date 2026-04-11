extends Area3D

var player_in_range := false

func _ready():
	# Connecting the signals via code
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body):
	# IMPORTANT: Your Player node MUST be in the "player" group
	if body.is_in_group("player"):
		player_in_range = true
		print("Near Key 2: Press E")

func _on_body_exited(body):
	if body.is_in_group("player"):
		player_in_range = false

func _process(_delta):
	if player_in_range and Input.is_action_just_pressed("interact"):
		pick_up_key()

func pick_up_key():
	# Find the player using the group
	var player = get_tree().get_first_node_in_group("player")
	
	if player:
		# Set the variable in your player script
		player.has_key2 = true
		print("Key 2 collected!")
		
		# Hierarchy: Key 2 (StaticBody3D) -> Sketchfab_Scene -> Area3D
		# We go up two parents to delete the whole 'Key 2' object
		var root_key_node = get_parent().get_parent()
		root_key_node.queue_free()
	else:
		print("Error: Could not find player. Is the Player node in the 'player' group?")
