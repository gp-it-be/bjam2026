extends Area2D

@onready var world: World = $"../World"
@onready var item_layer: TileMapLayer = $"../World/ItemLayer"
var readyToMove := true


func dataOfCurrent() -> TileData:
	var currentCoord = world.local_to_map(position)
	var data = world.get_cell_tile_data(currentCoord)
	return data
	
func tryMove(direction: Vector2i):
	if not readyToMove: return
	readyToMove = false
	var destinationCoord = world.local_to_map(position) + direction
	var destinationData = world.get_cell_tile_data(destinationCoord)
	var canWalk = true #can walk (and die) to an empty cell
	if destinationData:
		canWalk = destinationData.get_custom_data("walkable")
	if canWalk:
		doWalk(direction)
	else: 
		readyToMove = true
	
func doWalk(direction: Vector2i):
	create_tween().tween_property(
			self, "position", position + Vector2(direction * Data.tileSize), Data.moveCooldown
		).finished.connect(func():
		SignalBus.PlayerMoved.emit(world.local_to_map(position))
		readyToMove = true
		)
		

func _process(_delta: float) -> void:
	var currentCellData := dataOfCurrent()
	if not currentCellData:
		readyToMove = false
		print("You died")	
	#if not readyToMove: return
	if(Input.is_action_pressed("down")):
		tryMove(Vector2i.DOWN)
	if(Input.is_action_pressed("right")):
		tryMove(Vector2i.RIGHT)
	if(Input.is_action_pressed("up")):
		tryMove(Vector2i.UP)
	if(Input.is_action_pressed("left")):
		tryMove(Vector2i.LEFT)
