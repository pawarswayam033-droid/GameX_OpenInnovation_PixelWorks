extends Area3D

var player_in_range := false

func _ready():
	# Connect the signals to detect the player
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body):
	if body.is_in_group("player"):
		player_in_range = true
		print("Player near key - Press E to pick up")

func _on_body_exited(body):
	if body.is_in_group("player"):
		player_in_range = false
		print("Player left key range")

func _process(_delta):
	# Match the door's interaction logic
	if player_in_range and Input.is_action_just_pressed("interact"):
		pick_up_key()
		print("Key has been picked up")

func pick_up_key():
	var player = get_tree().get_first_node_in_group("player")
	
	if player:
		# Set the variable on the player script
		player.has_key = true
		print("Key added to inventory!")
		# Remove the key from the world
		queue_free()
	else:
		print("Error: No player found in group 'player'")
