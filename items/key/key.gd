extends Node2D
class_name Key

var coords: Vector2i

func _ready() -> void:
	SignalBus.PlayerMoved.connect(
		func(playerCoords): if coords == playerCoords: pickup()
	)

	var tween = create_tween().set_loops()
	tween.tween_property(self, "position:y", position.y -3, 0.9 + randf_range(-0.2, 0.2)).set_trans(Tween.TRANS_SINE)
	tween.tween_property(self, "position:y", position.y + 2, 0.3).set_trans(Tween.TRANS_SINE)

	
func pickup():
	SignalBus.KeyPickedUp.emit()
	queue_free()
