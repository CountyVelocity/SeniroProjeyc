extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_tree().current_scene = self
	await get_tree().create_timer(2).timeout
	get_tree().change_scene_to_file("res://Scenes/Menu/Title.tscn")
