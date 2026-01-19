extends Area2D
class_name Player

signal Died
signal ReachedFinish

@onready var world: World = $"../World"
var readyToMove := true
var inventory : Inventory
var lastMoveDirection := Vector2i.RIGHT
var alive = false

func _process(_delta: float) -> void:
	if not alive:return
	if world.doIDie(world.positionToCoord(position)):
		readyToMove = false
		alive = false
		Died.emit()	
	if(Input.is_action_pressed("use")):
		InteractUseCase.interact(world, self, lastMoveDirection)
	if not readyToMove: return
	if(Input.is_action_pressed("down")):
		if _moveTo(Vector2i.DOWN) == MoveUseCase.MoveResult.MOVED: return
	if(Input.is_action_pressed("right")):
		if _moveTo(Vector2i.RIGHT) == MoveUseCase.MoveResult.MOVED: return
	if(Input.is_action_pressed("up")):
		if _moveTo(Vector2i.UP) == MoveUseCase.MoveResult.MOVED: return
	if(Input.is_action_pressed("left")):
		if _moveTo(Vector2i.LEFT) == MoveUseCase.MoveResult.MOVED: return

func _moveTo(direction: Vector2i) -> MoveUseCase.MoveResult:
	var result = MoveUseCase.move(world, self, direction)
	if result == MoveUseCase.MoveResult.MOVED:
		lastMoveDirection = direction
	return result

func doMove(coord: Vector2i):
	readyToMove = false
	var speedFactor = 1 + 0.3 * inventory.amountKeys()
	create_tween().tween_property(
			self, "position", World.coordToCenterPosition(coord), Data.moveCooldown * speedFactor
		).finished.connect(func():readyToMove = true)
		
func win():
	readyToMove = false
	ReachedFinish.emit()
	

func hasKey() -> bool:
	return inventory.hasKey()
	
func removeKey():
	inventory.removeKey()
	
func addKey():
	inventory.addKey()
