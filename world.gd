extends TileMapLayer

class_name World


const DISSAPEAR_EFFECT = preload("uid://dfu3n5sk8a8al")

func makeDissapear(coord: Vector2):
	var effect := DISSAPEAR_EFFECT.instantiate() as DissapearEffect
	effect.position = coordToPosition(coord)
	effect.finished.connect(func():
		print("dissapear complete - make realy dissapear")
		erase_cell(coord)
		)
	add_child(effect)
	print("start dissapearing of ", coord)



func coordToPosition(coord:Vector2):
	return coord*Data.tileSize #+ Vector2(Data.tileSize/2, Data.tileSize/2)
