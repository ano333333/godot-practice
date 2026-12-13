extends CharacterBody2D

@export var speed: float = 300.0
@export var max_hp: float = 100.0
@export var invincible_time: float = 0.5

@onready var body: Polygon2D = $Body
@onready var hurtbox: Area2D = $Hurtbox
@onready var invincible_timer: Timer = $InvincibleTimer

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

	_check_enemy_contact()


func _check_enemy_contact() -> void:
	if not invincible_timer.is_stopped() or hp <= 0.0:
		return
	for area in hurtbox.get_overlapping_areas():
		var enemy := area.get_parent() as Enemy
		if enemy:
			take_damage(enemy.contact_damage)
			break


func take_damage(amount: float) -> void:
	hp = max(hp - amount, 0.0)
	invincible_timer.start()
	modulate = Color(1, 0.4, 0.4)
	if hp <= 0.0:
		modulate = Color(1, 0.0, 0.0)
		set_physics_process(false)


func _on_invincible_timer_timeout() -> void:
	if hp > 0.0:
		modulate = Color.WHITE
