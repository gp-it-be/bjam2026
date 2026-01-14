extends RefCounted

class_name OpenDoorRule

static func open(door: Door, player: Player) -> OpenResult:
		if not player.hasKey():
			return OpenResult.MISSING_KEY
		door.open()
		player.removeKey()
		return OpenResult.OPENED

enum OpenResult{
	OPENED,
	MISSING_KEY
}
