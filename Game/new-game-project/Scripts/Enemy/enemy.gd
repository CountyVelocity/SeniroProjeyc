extends AnimatedSprite2D

@export var enemy_type = 0

func _ready() -> void:
	if randi_range(0, 3) != 0:
		queue_free()

func _physics_process(delta: float) -> void:
	if enemy_type == 0:
		play("Hover")
	else:
		play("Walk")
	position.x -= 10*delta


func _on_hit_area_entered(area: Area2D) -> void:
	queue_free()
