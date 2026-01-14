extends Node2D
@onready var player: Area2D = $player
@onready var inventory: Inventory = $Inventory

func _ready() -> void:
	player.inventory = inventory
