extends Node2D
class_name Door

var coords: Vector2i
var opened := false

func _ready():
	SignalBus.DoorOpened.connect(func(otherDoorCoord: Vector2i):
		if otherDoorCoord.distance_to(coords) == 1:
			openWithoutKey()
		)

func open():
	openWithoutKey()
	
func openWithoutKey():
	if opened:
		return
	opened = true
	queue_free()	
	SignalBus.DoorOpened.emit(coords)
