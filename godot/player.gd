extends CharacterBody2D

@export var speed: float = 300.0
@export var max_hp: float = 100.0

@onready var body: Polygon2D = $Body

var hp: float


func _ready() -> void:
	print("[Player] ready position = ", position)
	hp = max_hp


func _physics_process(_delta: float) -> void:
	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction * speed

	if direction != Vector2.ZERO:
		body.rotation = direction.angle()

	move_and_slide()
