extends CharacterBody2D

const SPEED = 300.0
var health: int = 100 

const PLAYER_BULLET = preload("res://PlayerBullet.tscn")
var can_shoot = true
const SHOOT_COOLDOWN = 0.5 

func _ready():
	add_to_group("player")
	if GameStats:
		GameStats.reset()

func _physics_process(_delta):
	# Movement Logic
	var direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	if direction != Vector2.ZERO:
		velocity = direction * SPEED
		if abs(direction.x) > abs(direction.y):
			$AnimatedSprite2D.play("walk_right" if direction.x > 0 else "walk_left")
		else:
			$AnimatedSprite2D.play("walk_up" if direction.y < 0 else "walk_down")
	else:
		velocity = velocity.move_toward(Vector2.ZERO, SPEED)
		if $AnimatedSprite2D.animation != "idle":
			$AnimatedSprite2D.play("idle")
	move_and_slide()

func _process(_delta):
	if Input.is_action_pressed("ui_accept") and can_shoot:
		shoot()

func shoot():
	can_shoot = false
	var b = PLAYER_BULLET.instantiate()
	b.global_position = global_position 
	b.rotation = -PI / 2
	get_tree().root.add_child(b)
	await get_tree().create_timer(SHOOT_COOLDOWN).timeout 
	can_shoot = true

func take_damage(amount: int):
	health -= amount
	var tween = create_tween()
	tween.tween_property($AnimatedSprite2D, "modulate", Color.RED, 0.05)
	tween.tween_property($AnimatedSprite2D, "modulate", Color.WHITE, 0.05)
	
	if health <= 0:
		die()

func die():
	if GameStats:
		GameStats.timer_active = false
	
	get_tree().call_deferred("change_scene_to_file", "res://GameOver.tscn")
	
	get_tree().call_group("bullets", "queue_free")

func _on_hurtbox_area_entered(area: Area2D) -> void:
	if area.is_in_group("boss_hurtbox"):
		take_damage(100)
		return 

	if area.is_in_group("bullets"):
		take_damage(7)
		area.queue_free()
