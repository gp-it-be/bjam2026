extends Control
@onready var player: Player = $Level/player
@onready var inventory: Inventory = $Level/Inventory

var level : int

func _ready() -> void:
	level = Data.currentLevel
	player.inventory = inventory
	player.Died.connect(reload)
	player.ReachedFinish.connect(func():
		Data.currentLevel += 1
		reload()
		)
	await fadeIn()
	player.alive = true
	
func reload():
	await fadeOut()
	get_tree().reload_current_scene()
	
func fadeOut():
	await fade(0.0, 1.0)
	
func fadeIn():
	showTextForAWhile()
	await fade(1.0, 0.0)
	
func fade(fromAlpha, toAlpha):
	var rect = ColorRect.new()
	rect.color = Color(0.0, 0.0, 0.0, fromAlpha)
	rect.size = Vector2(2000,1000)
	rect.custom_minimum_size= Vector2(2000,1000)
	add_child(rect)
	await create_tween().tween_property(rect, "color:a", toAlpha, 0.5).finished

func showTextForAWhile():
	var label = $RichTextLabel
	label .text = "Level " + str(level) 
	label.scale = Vector2(10,10)
	label.pivot_offset = label.size/2
	label.modulate.a = 0.0
	var tween = create_tween()
	tween.tween_property(label, "modulate:a", 0.9, 1)
	await tween.parallel().tween_property(label,"scale", Vector2(1,1), 1).finished
	#await get_tree().create_timer(0.4).timeout
	await create_tween().tween_property(label, "modulate:a", 0.0, 0.4).finished
	label.hide()
	
