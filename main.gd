extends Node2D
@onready var player: Player = $player
@onready var inventory: Inventory = $Inventory

func _ready() -> void:
	player.inventory = inventory
	player.Died.connect(reload)
	
	var rect = ColorRect.new()
	rect.color = Color(0.0, 0.0, 0.0, 1.0)
	rect.size = Vector2(2000,1000)
	rect.custom_minimum_size= Vector2(2000,1000)
	add_child(rect)
	
	create_tween().tween_property(rect, "color:a", 0, 0.5).finished.connect(func():
		player.alive = true
	)
	
	
func reload():
	var rect = ColorRect.new()
	rect.color = Color(0.0, 0.0, 0.0, 0.0)
	rect.size = Vector2(2000,1000)
	rect.custom_minimum_size= Vector2(2000,1000)
	add_child(rect)
	
	create_tween().tween_property(rect, "color:a", 1.0, 0.5).finished.connect(func():
		get_tree().reload_current_scene()
	)
	
	
