extends Area2D

@onready var world: World = $"../World"


func _input(event: InputEvent) -> void:
	if(event.is_action_pressed("down")):
		position.y += Data.tileSize
	if(event.is_action_pressed("right")):
		position.x += Data.tileSize
	if(event.is_action_pressed("up")):
		position.y -= Data.tileSize
	if(event.is_action_pressed("left")):
		position.x -= Data.tileSize
		
		
	var currentCell = world.local_to_map(position)
	world.makeDissapear(currentCell)
	
func dataOfCurrent() -> TileData:
	var currentCell = world.local_to_map(position)
	var data = world.get_cell_tile_data(currentCell)
	return data
	
func _process(delta: float) -> void:
	var currentCellData := dataOfCurrent()
	if not currentCellData:
		print("You died")
	
	
	
