extends Node2D

var speed = 2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.Score = 0
	get_tree().current_scene = self

func _physics_process(delta: float) -> void:
	speed += delta/10
	Global.Score += 1
	speed = clamp(speed, 1.5, 5.0)
	$BG/HousePar.autoscroll.x = speed * -40
	$BG/HousePar.autoscroll.x = speed * -20
