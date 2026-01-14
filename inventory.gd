extends Node2D
class_name Inventory

var keys := 0
var markers

@onready var key_texture: Texture2D = preload("res://items/key/key.png")

func _ready():
	SignalBus.KeyPickedUp.connect(addKey)
	markers = [$Slot1Marker,$Slot2Marker,$Slot3Marker]
	
func addKey():
	keys +=1
	queue_redraw()

	
func removeKey():
	keys -=1
	queue_redraw()

func hasKey():
	return keys > 0 

func amountKeys():
	return keys

func _draw():
	for i in [0,1,2]:
		if keys > i:
			drawKeyAt(markers[i].position)
	
func drawKeyAt(__position: Vector2 ):
	draw_texture(key_texture, __position)
	
