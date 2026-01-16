extends RefCounted
class_name InteractUseCase


static func interact(world: World, player: Player):
	var maybeDoor = world.whatsInFrontOf(world.positionToCoord(player.position), player.lastMoveDirection)
	if maybeDoor is Door:
		OpenDoorRule.open(maybeDoor, player, world)
