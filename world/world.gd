extends TileMapLayer

class_name World
@onready var item_layer: ItemLayer = $ItemLayer

const DISSAPEAR_EFFECT = preload("uid://dfu3n5sk8a8al")


func doIDie(currentCoord: Vector2i) -> bool:
	var data = get_cell_tile_data(currentCoord)
	return data == null

func makeDissapear(coord: Vector2):
	var effect := DISSAPEAR_EFFECT.instantiate() as DissapearEffect
	effect.position = coordToPosition(coord)
	effect.finished.connect(func():
		erase_cell(coord)
		)
	add_child(effect)

func whatsInFrontOf(coord: Vector2i, direction: Vector2i) :
	var inFront = coord + direction
	var maybeDoor =  _doorAt(inFront)
	if maybeDoor: 
		return maybeDoor
	var maybeKey = _keyAt(inFront)
	if maybeKey: return maybeKey
	if item_layer.isFinish(inFront):
		return Finish.new()
	if _canWalkOn(inFront):
		return null
	return Wall.new()
	
func doorsAdjacantTo(coord: Vector2i) -> Array[Door]:
	var adjacantDoors:Array[Door] = []
	for direction in [Vector2i.DOWN, Vector2i.LEFT,Vector2i.RIGHT, Vector2i.UP ]:
		var door = _doorAt(coord + direction)
		if door: adjacantDoors.append(door)
	return adjacantDoors

func _doorAt(coord:Vector2i) -> Door:
	return item_layer.doors.get(coord, null)


func _keyAt(coord:Vector2i) -> Key:
	return item_layer.keys.get(coord, null)
	
func _canWalkOn(coord:Vector2i):
	var destinationData = get_cell_tile_data(coord)
	if destinationData:
		var walkable = destinationData.get_custom_data("walkable")
		return walkable
	else:
		return true

func positionToCoord(__position:Vector2):
	return local_to_map(__position)

static func coordToPosition(coord:Vector2):
	return coord*Data.tileSize

static func coordToCenterPosition(coord:Vector2):
	return coord*Data.tileSize + Vector2(int(Data.tileSize/2.0), int(Data.tileSize/2.0))

class Wall:
	pass
	
class Finish:
	pass
