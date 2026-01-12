extends TileMapLayer

const KEY = preload("uid://cxg4widtgixaq")


func _ready():
	var used = get_used_cells()
	var totalKeys := 0
	
	for itemCell in used:
		var type = get_cell_tile_data(itemCell).get_custom_data("itemType")
	
		var instance
		match type:
			"Key": 
				instance = KEY.instantiate() as Key
				totalKeys += 1
		
		instance.position = World.coordToCenterPosition(itemCell)
		instance.coords = itemCell
		add_child(instance)
		
		erase_cell(itemCell)
		
	if(totalKeys > 3):
		push_warning("More than 3 keys but inventory cant handle that")
