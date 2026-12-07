extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_tree().current_scene = self
	$LOGO.play("default")
	$Start.play("default")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_key_pressed(KEY_ENTER):
		get_tree().change_scene_to_file("res://Scenes/Game.tscn")
