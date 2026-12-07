extends TileMapLayer

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	position.x -= $"..".speed
	position.x = clampf(position.x, -257.0, 256.0)

func _process(delta: float) -> void:
	if position.x <= -254:
		print(position)
		var next_chunk = load("res://Scenes/Chunks/"+str(randi_range(1,15))+".tscn")
		var load = next_chunk.instantiate() 
		load.position.x = position.x+510
		print(load.position)
		$"..".add_child(load)
		queue_free()
