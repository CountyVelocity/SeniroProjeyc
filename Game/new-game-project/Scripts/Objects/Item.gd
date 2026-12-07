extends Area2D

@onready var type = randi_range(0,1)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print(name)
	if !is_in_group("Poly"):
		if type == 0:
			add_to_group("Attack")
			$AnimatedSprite2D.play("Chip")
		if type == 1:
			add_to_group("Timer")
			$AnimatedSprite2D.play("Watch")
	else:
		$AnimatedSprite2D.play("Poly")


func _on_animated_sprite_2d_animation_finished() -> void:
	queue_free()


func _on_area_entered(area: Area2D) -> void:
	$AnimatedSprite2D.play("Collect")
