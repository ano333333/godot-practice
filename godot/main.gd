extends Node2D

@onready var player: CharacterBody2D = $Player
@onready var info: Label = $UI/Info


func _ready() -> void:
	print_tree_pretty()
	info.text = ("WASD / 矢印キー で移動")
