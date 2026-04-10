extends Camera3D

@export var shake_strength := 0.08
@export var shake_speed := 10.0

var time := 0.0
var original_position := Vector3.ZERO

@onready var player = get_parent()

func _ready():
	original_position = position

func _process(delta):
	time += delta * shake_speed

	var is_sprinting = Input.is_action_pressed("sprint")

	if is_sprinting:
		var offset = Vector3(
			sin(time * 1.3),
			sin(time * 1.7),
			sin(time * 1.1)
		) * shake_strength

		position = original_position + offset
	else:
		# Smoothly return to original position
		position = position.lerp(original_position, delta * 5)
