extends CanvasLayer

signal solved
signal failed_attempt

@export var correct_code := "4312"
@export var max_attempts := 3

var input_code := ""
var attempts := 0

@onready var display = $Control/DisplayText
@onready var beep = $Control/BeepSound
@onready var error = $Control/ErrorSound
@onready var anim = $Control/AnimationPlayer

func _ready():
	process_mode = Node.PROCESS_MODE_ALWAYS
	update_display()

func press_digit(d):
	beep.play()
	input_code += str(d)
	update_display()

	# Horror effect: flicker on input
	anim.play("flicker")

	if input_code.length() >= correct_code.length():
		check_code()

func update_display():
	display.text = "*".repeat(input_code.length())

func check_code():
	if input_code == correct_code:
		display.text = "OPEN"
		emit_signal("solved")
		close_puzzle()
	else:
		attempts += 1
		display.text = "ERROR"
		error.play()
		anim.play("glitch")

		emit_signal("failed_attempt")

		if attempts >= max_attempts:
			trigger_horror()

		await get_tree().create_timer(1.5).timeout
		input_code = ""
		update_display()

func trigger_horror():
	print("Something is coming...") # connect this to stalker AI

func close_puzzle():
	await get_tree().create_timer(1.0).timeout
	get_tree().paused = false
	queue_free()
