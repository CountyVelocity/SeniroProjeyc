extends CharacterBody2D


const SPEED = 200.0
const JUMP_VELOCITY = -400.0


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		$AnimatedSprite2D.play("jump")

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY


	if Input.is_action_pressed("crouch"):
		velocity.y += SPEED
		$CollisionShape2D.disabled = true
		$AnimatedSprite2D.play("crouch")
	else:
		$CollisionShape2D.disabled = false
		if is_on_floor():
			$AnimatedSprite2D.play("idle")

	move_and_slide()
