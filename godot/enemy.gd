class_name Enemy
extends CharacterBody2D

@export var data: EnemyData

var target: Node2D
var hp: float
var contact_damage: float

@onready var body: Polygon2D = $Body


func _ready() -> void:
	hp = data.max_hp
	contact_damage = data.contact_damage
	body.color = data.color
	scale = Vector2.ONE * data.size


func _physics_process(_delta: float) -> void:
	if not is_instance_valid(target):
		return
	var direction := (target.global_position - global_position).normalized()
	velocity = direction * data.speed
	move_and_slide()
	rotation = direction.angle()
