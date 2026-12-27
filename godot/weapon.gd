extends Node2D

@export var data: WeaponData

@onready var cooldown_timer: Timer = $CooldownTimer

func _ready() -> void:
	cooldown_timer.wait_time = data.cooldown
	cooldown_timer.timeout.connect(_on_cooldown_timer_timeout)
	cooldown_timer.start()

func _on_cooldown_timer_timeout() -> void:
	var target := _find_nearest_enemy()
	if target == null:
		return
	var projectile := data.projectile_scene.instantiate()
	projectile.direction = (target.global_position - global_position).normalized()
	projectile.speed = data.projectile_speed
	projectile.damage = data.damage
	projectile.global_position = global_position
	get_tree().current_scene.add_child(projectile)

func _find_nearest_enemy() -> Node2D:
	var nearest: Node2D = null
	var nearest_dist := data.attack_range * data.attack_range
	for enemy: Node2D in get_tree().get_nodes_in_group("enemies"):
		var d := global_position.distance_squared_to(enemy.global_position)
		if d < nearest_dist:
			nearest_dist = d
			nearest = enemy
	return nearest
