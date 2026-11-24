extends AnimatedSprite2D

@export var enemy_type = 0

func _physics_process(delta: float) -> void:
	if enemy_type == 0:
		play("Hover")
	else:
		play("Walk")
	position.x -= 5
