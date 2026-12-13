extends Node2D

@onready var player: CharacterBody2D = $Player
@onready var info: Label = $UI/Info
@onready var spawner: Node2D = $EnemySpawner


func _ready() -> void:
	info.text = create_info_text(player.hp, player.max_hp)


func _process(_delta: float) -> void:
	info.text = create_info_text(player.hp, player.max_hp)


func create_info_text(full_hp: float, cur_hp: float) -> String:
	return "WASD / 矢印キー で移動\nHP: %d / %d" % [cur_hp, full_hp]
