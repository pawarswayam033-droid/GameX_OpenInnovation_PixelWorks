extends Area3D

var player_in_range := false

func _ready():
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

	print("Hatch door active:", name)

func _on_body_entered(body):
	print("Collision with:", body.name)

	if body.is_in_group("player"):
		player_in_range = true
		print("Near hatch: Press E")

func _on_body_exited(body):
	if body.is_in_group("player"):
		player_in_range = false
		print("Left hatch area")

func _process(_delta):
	if player_in_range and Input.is_action_just_pressed("interact"):
		try_open()

func try_open():
	var player = get_tree().get_first_node_in_group("player")

	if player:
		if player.collectables >= 4:
			print("All collectables found! Escaping...")
			end_game()
		else:
			print("Need more collectables:", player.collectables, "/4")
	else:
		print("Player not found!")
func end_game():
	print("YOU ESCAPED!")

	await get_tree().create_timer(1.5).timeout
	get_tree().quit()
