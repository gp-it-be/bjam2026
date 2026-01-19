extends RefCounted

class_name MoveUseCase

static func move(world: World, player:Player, direction: Vector2i) -> MoveResult:
	var inFrontOf = world.whatsInFrontOf(world.positionToCoord(player.position), direction)
	if inFrontOf is World.Wall:
		return MoveResult.BLOCKED_BY_OBSTACLE
	if inFrontOf is Door:
		var result = OpenDoorRule.open(inFrontOf, player, world) 
		if result == OpenDoorRule.OpenResult.MISSING_KEY:
			return MoveResult.BLOCKED_BY_DOOR

	var destination = world.positionToCoord(player.position) + direction
	player.doMove(destination)
	
	if inFrontOf is Key:
		PickupKeyRule.pickup(inFrontOf, player)
	world.makeDissapear(destination)
	
	if inFrontOf is World.Finish:
		player.win()
	
	return MoveResult.MOVED

enum MoveResult{
	MOVED,
	BLOCKED_BY_DOOR,
	BLOCKED_BY_OBSTACLE
}
