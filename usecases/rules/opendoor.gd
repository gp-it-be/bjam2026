extends RefCounted

class_name OpenDoorRule

static func open(door: Door, player: Player, world: World) -> OpenResult:
		if not player.hasKey():
			return OpenResult.MISSING_KEY
		door.open()
		player.removeKey()
		
		openAdjacantDoors(door.coords, world)
		
		return OpenResult.OPENED

static func openAdjacantDoors(coords: Vector2i, world:World):
	for door in  world.doorsAdjacantTo(coords):
		door.open()


enum OpenResult{
	OPENED,
	MISSING_KEY
}
