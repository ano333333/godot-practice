extends Area2D

var direction := Vector2.RIGHT
var speed := 500.0
var damage := 10.0

@onready var lifetime_timer: Timer = $LifetimeTimer

func _ready() -> void:
	rotation = direction.angle()
	area_entered.connect(_on_area_entered)
	lifetime_timer.timeout.connect(queue_free)

func _physics_process(delta: float) -> void:
	global_position += direction * speed * delta

func _on_area_entered(area: Area2D) -> void:
	if is_queued_for_deletion():
		return
	if area.has_method("take_damage"):
		area.take_damage(damage)
		queue_free()
