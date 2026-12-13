extends Node2D

@onready var player: CharacterBody2D = $Player
@onready var info: Label = $UI/Info
@onready var spawner: Node2D = $EnemySpawner


func _ready() -> void:
	info.text = create_info_text(player.hp, player.max_hp)


func _process(_delta: float) -> void:
	info.text = create_info_text(player.max_hp, player.hp)
	if player.hp <= 0.0:
		get_tree().paused = true
		await get_tree().create_timer(3.0).timeout
		get_tree().reload_current_scene()


func create_info_text(full_hp: float, cur_hp: float) -> String:
	var text := "WASD / 矢印キー で移動\nHP: %d / %d" % [cur_hp, full_hp]
	if cur_hp <= 0.0:
		text += "\nリスタート中"
	return text
