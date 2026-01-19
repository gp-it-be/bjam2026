extends TileMapLayer

const LIGHT_SHINE = preload("uid://tiij66pd2h8b")


func _ready() -> void:	
	for cellWithLightSource in get_used_cells():
		var lightShine = LIGHT_SHINE.instantiate()
		lightShine.position = World.coordToCenterPosition(cellWithLightSource)
		add_child(lightShine)
