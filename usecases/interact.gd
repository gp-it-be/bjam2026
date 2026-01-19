extends RefCounted
class_name InteractUseCase


static func interact(world: World, player: Player, direction: Vector2i):
	var maybeDoor = world.whatsInFrontOf(world.positionToCoord(player.position), direction)
	if maybeDoor is Door:
		OpenDoorRule.open(maybeDoor, player, world)
