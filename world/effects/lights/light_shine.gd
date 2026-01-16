extends PointLight2D


func _ready():
	flicker()
	
func flicker():
	var originalScale = texture_scale
	var originalEnergy = energy
	var tween = create_tween()
	var factor = randf_range(1.2,1.4)
	tween.tween_property(self, "energy", factor, factor)
	tween.parallel().tween_property(self, "texture_scale", factor, factor)
	tween.tween_property(self, "energy", originalEnergy, factor)
	tween.parallel().tween_property(self, "texture_scale", originalScale, factor)
	tween.set_loops()
