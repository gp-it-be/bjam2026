extends Area2D
class_name Player

@onready var world: World = $"../World"
@onready var item_layer: TileMapLayer = $"../World/ItemLayer"
var readyToMove := true
var inventory : Inventory
var lastMoveDirection := Vector2i.RIGHT

func _process(_delta: float) -> void:
	if world.doIDie(world.positionToCoord(position)):
		readyToMove = false
		#print("You died")	
	if(Input.is_action_pressed("use")):
		InteractUseCase.interact(world, self)
	if not readyToMove: return
	if(Input.is_action_pressed("down")):
		print("down")
		if _moveTo(Vector2i.DOWN) == MoveUseCase.MoveResult.MOVED: return
	if(Input.is_action_pressed("right")):
		print("right")
		if _moveTo(Vector2i.RIGHT) == MoveUseCase.MoveResult.MOVED: return
	if(Input.is_action_pressed("up")):
		print("up")
		if _moveTo(Vector2i.UP) == MoveUseCase.MoveResult.MOVED: return
	if(Input.is_action_pressed("left")):
		print("left")
		if _moveTo(Vector2i.LEFT) == MoveUseCase.MoveResult.MOVED: return

func _moveTo(direction: Vector2i) -> MoveUseCase.MoveResult:
	var result = MoveUseCase.move(world, self, direction)
	print(result)
	if result == MoveUseCase.MoveResult.MOVED:
		lastMoveDirection = direction
	return result

func doMove(coord: Vector2i) :
	readyToMove = false
	var speedFactor = 1 + 0.3 * inventory.amountKeys()
	create_tween().tween_property(
			self, "position", World.coordToCenterPosition(coord), Data.moveCooldown * speedFactor
		).finished.connect(func():readyToMove = true)

func hasKey() -> bool:
	return inventory.hasKey()
	
func removeKey():
	inventory.removeKey()
	
func addKey():
	inventory.addKey()
