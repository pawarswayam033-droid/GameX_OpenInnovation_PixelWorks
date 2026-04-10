extends StaticBody3D

@export var slide_distance := 1.5
@export var slide_speed := 4.0

var is_open := false
var closed_position := Vector3.ZERO
var open_position := Vector3.ZERO

func _ready():
	closed_position = global_position
	open_position = global_position + Vector3(0, 0, slide_distance)

func _process(delta):
	var target = open_position if is_open else closed_position
	global_position = global_position.lerp(target, delta * slide_speed)

func interact():
	is_open = !is_open
