extends TileMapLayer

class_name ItemLayer

const KEY = preload("uid://cxg4widtgixaq")
const DOOR = preload("uid://dilojgwhqv2ox")

var doors : Dictionary[Vector2i, Door] = {}
var keys : Dictionary[Vector2i, Key] = {}
var finishes :Array[Vector2i]

func _ready():
	var used = get_used_cells()
	var totalKeys := 0
	
	for itemCell in used:
		var type = get_cell_tile_data(itemCell).get_custom_data("itemType")
	
		var instance
		print("setting up item of type ", type)
		match type:
			"Key": 
				instance = KEY.instantiate() as Key
				totalKeys += 1
				keys[itemCell] = instance
				instance.tree_exited.connect(func (): keys.erase(itemCell))
			"Door":
				instance = DOOR.instantiate() as Door
				doors[itemCell] = instance
				instance.tree_exited.connect(func (): doors.erase(itemCell))
			"Finish":
				finishes.append(itemCell)
				continue
		
		instance.position = World.coordToCenterPosition(itemCell)
		instance.coords = itemCell
		add_child(instance)
		
		erase_cell(itemCell)
		
	if(totalKeys > 3):
		push_warning("More than 3 keys but inventory cant handle that")
		

func isFinish(coord: Vector2i):
	return finishes.has(coord)
