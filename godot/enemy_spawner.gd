extends Node2D

@export var enemy_scene: PackedScene
@export var enemy_types: Array[EnemyData] = []
@export var target: Node2D
@export var spawn_radius: float = 750.0

var rng := RandomNumberGenerator.new()


func _ready() -> void:
	rng.randomize()


func _on_spawn_timer_timeout() -> void:
	if not is_instance_valid(target):
		return
	var enemy := enemy_scene.instantiate()
	enemy.data = enemy_types[rng.randi_range(0, enemy_types.size() - 1)]

	var angle := rng.randf_range(0.0, TAU)
	enemy.global_position = target.global_position + Vector2.from_angle(angle) * spawn_radius
	enemy.target = target
	add_child(enemy)
