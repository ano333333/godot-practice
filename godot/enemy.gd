class_name Enemy
extends CharacterBody2D

@export var speed: float = 90.0
@export var contact_damage: float = 10.0

var target: Node2D


func _physics_process(_delta: float) -> void:
	if not is_instance_valid(target):
		return
	var direction := (target.global_position - global_position).normalized()
	velocity = direction * speed
	move_and_slide()
	rotation = direction.angle()
