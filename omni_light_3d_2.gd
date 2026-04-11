extends OmniLight3D

## Minimum brightness of the flicker
@export var min_energy := 0.1
## Maximum brightness (your normal light level)
@export var max_energy := 2.0
## How fast the light recalculates its flicker
@export var flicker_speed := 0.05

var time_passed := 0.0

func _process(delta):
	time_passed += delta
	
	if time_passed >= flicker_speed:
		time_passed = 0.0
		
		var chance = randf()
		
		if chance > 0.8:
			# 20% chance to go almost dark
			light_energy = randf_range(0.0, min_energy)
			flicker_speed = randf_range(0.02, 0.1)
		elif chance > 0.4:
			# 40% chance of a medium dimming
			light_energy = randf_range(min_energy, max_energy * 0.5)
			flicker_speed = randf_range(0.05, 0.15)
		else:
			# Normal bright state
			light_energy = max_energy
			flicker_speed = randf_range(0.1, 0.4)
