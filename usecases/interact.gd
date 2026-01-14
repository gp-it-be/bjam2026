extends RefCounted
class_name InteractUseCase


static func interact(world: World, player: Player):
	if not player.hasKey():
		return 
	var maybeDoor = world.whatsInFrontOf(world.positionToCoord(player.position), player.lastMoveDirection)
	if maybeDoor is Door:
		maybeDoor.open()
		player.removeKey()
