extends Node2D
class_name DissapearEffect

signal finished


func _ready() -> void:
	$ColorRect.modulate.a = 0.0
	create_tween().tween_property($ColorRect, "modulate:a", 0.7, 2.0).finished.connect(
		func():
		finished.emit()
		queue_free()
	)
	
