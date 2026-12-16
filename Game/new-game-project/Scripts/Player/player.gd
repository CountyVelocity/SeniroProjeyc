extends CharacterBody2D


const SPEED = 200.0
const JUMP_VELOCITY = -350.0
var power = false
@onready var stage = $".."


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if !$RayCast2D.is_colliding():
		if $Attack.is_stopped():
			position.x = lerpf(position.x, 32, 15 * delta)
		else:
			position.x = lerpf(position.x, 48, 25 * delta)
	if not is_on_floor():
		velocity += get_gravity() * delta
		if $Attack.is_stopped():
			$AnimatedSprite2D.play("jump")
		if $RayCast2D.is_colliding() and velocity.y < 200:
			$Attack4.play()
			velocity.y = -500
			position.x -= 10

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		$Jump.play()
		velocity.y = JUMP_VELOCITY

	if Input.is_action_just_pressed("attack") and power and $Attack.is_stopped():
		$Attack2.play()
		$Attack.start()

	if Input.is_action_just_pressed("crouch") and !is_on_floor():
		$Attack4.play()

	if !$Attack.is_stopped():
		$AnimatedSprite2D.play("attack")
		$AttackBox/CollisionShape2D.disabled = false
	elif Input.is_action_pressed("crouch"):
		velocity.y += SPEED
		$AttackBox/CollisionShape2D.disabled = true
		$CollisionShape2D.disabled = true
		$AnimatedSprite2D.play("crouch")
	elif !$Ceiling.is_colliding():
		$AttackBox/CollisionShape2D.disabled = true
		$CollisionShape2D.disabled = false
		if is_on_floor():
			$AnimatedSprite2D.play("idle")

	move_and_slide()


func _on_attack_box_area_entered(area: Area2D) -> void:
	$Attack.start()
	$Kill.play()
	Global.Score += 100


func _on_collect_area_entered(area: Area2D) -> void:
	if area.is_in_group("Collectable"):
		Global.Score += 50
	if area.is_in_group("Timer"):
		Global.Score += 200
		area.get_node("Time").play()
		stage.speed -= 2
	if area.is_in_group("Attack"):
		Global.Score += 200
		area.get_node("Attack").play()
		$AttackBox/CollisionShape2D.disabled = false
		power = true
		$AttackBox.show()
	if area.is_in_group("Poly"):
		area.get_node("Poly").play()


func _on_hurt_box_area_entered(area: Area2D) -> void:
	if $Attack.is_stopped():
		if power:
			$Hit.play()
			power = false
			$AttackBox/CollisionShape2D.disabled = true
			$AttackBox.hide()
		else:
			if Global.Score > Global.HighScore:
				Global.HighScore = Global.Score
			get_tree().change_scene_to_file("res://Scenes/Menu/Gameover.tscn")


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	if position.x < -20:
		Global.HighScore = Global.Score
		get_tree().change_scene_to_file("res://Scenes/Menu/Gameover.tscn")
