extends Area2D
class_name Player

@onready var world: World = $"../World"
@onready var item_layer: TileMapLayer = $"../World/ItemLayer"
var readyToMove := true
var inventory : Inventory
var lastMoveDirection := Vector2i.RIGHT

func dataOfCurrent() -> TileData:
	var currentCoord = world.local_to_map(position)
	var data = world.get_cell_tile_data(currentCoord)
	return data
	
func hasKey() -> bool:
	return inventory.hasKey()
	
func removeKey():
	inventory.removeKey()
	
func tryInteract():
	InteractUseCase.interact(world, self)
	#if inventory.keys > 0:
		#world.tryOpenDoorAt(world.local_to_map(position) + lastMoveDirection)
	

func tryMove(direction: Vector2i):
	if not readyToMove: return
	readyToMove = false
	var destinationCoord = world.local_to_map(position) + direction
	if world.canWalk(destinationCoord):
		doWalk(direction)
	else: 
		#TODO into usecase of wlaking
		#if  inventory.keys > 0:
			#world.tryOpenDoorAt(destinationCoord)
		readyToMove = true
	
func doWalk(direction: Vector2i):
	lastMoveDirection = direction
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
	if(Input.is_action_pressed("use")):
		tryInteract()
	#if not readyToMove: return
	if(Input.is_action_pressed("down")):
		tryMove(Vector2i.DOWN)
	if(Input.is_action_pressed("right")):
		tryMove(Vector2i.RIGHT)
	if(Input.is_action_pressed("up")):
		tryMove(Vector2i.UP)
	if(Input.is_action_pressed("left")):
		tryMove(Vector2i.LEFT)
	
