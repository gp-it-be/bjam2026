extends Node2D
class_name Door

var coords: Vector2i


func open():
	queue_free()	
