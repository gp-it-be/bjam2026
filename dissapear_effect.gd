extends Node2D
class_name DissapearEffect

signal finished


func _ready() -> void:
	$ColorRect.modulate.a = 0.0
	var tween = create_tween()
	tween.tween_property($ColorRect, "modulate:a", 0.7, 0.3)
	tween.tween_property($ColorRect, "modulate:a", 0.2, 0.3)
	tween.tween_property($ColorRect, "modulate:a", 0.7, 0.2)
	tween.tween_property($ColorRect, "modulate:a", 0.2, 0.2)
	
	for i in range(0,5):
		tween.tween_property($ColorRect, "modulate:a", 0.7, 0.05)
		tween.tween_property($ColorRect, "modulate:a", 0.2, 0.05)
	
	tween.finished.connect(
		func():
		finished.emit()
		queue_free()
	)
	
