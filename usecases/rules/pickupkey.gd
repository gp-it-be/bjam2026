extends Node

class_name PickupKeyRule

static func pickup(key:Key, player:Player):
	key.pickup()
	player.addKey()
