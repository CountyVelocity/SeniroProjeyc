extends Node2D


func _process(delta: float) -> void:
	if !get_tree().paused:
		$Label.show()
		$Pause.hide()
		if Input.is_action_just_pressed("pause"):
			get_tree().paused = true
	else:
		$Label.hide()
		$Pause.show()



func _on_q_pressed() -> void:
	if get_tree().paused:
		get_tree().paused = false
		get_tree().quit()


func _on_t_pressed() -> void:
	if get_tree().paused:
		get_tree().paused = false
		get_tree().change_scene_to_file("res://Scenes/Menu/Title.tscn")


func _on_r_pressed() -> void:
	if get_tree().paused:
		get_tree().paused = false
