extends Node2D

var boss_health: int = 300

func take_damage(amount: int):
	boss_health -= amount
	
	modulate = Color.RED
	await get_tree().create_timer(0.05).timeout
	modulate = Color.WHITE
	
	if boss_health <= 0:
		die()

func die():
	if GameStats:
		GameStats.timer_active = false
		var player = get_tree().get_first_node_in_group("player")
		if player:
			GameStats.last_player_health = player.health
			
	get_tree().change_scene_to_file("res://Victory.tscn")
	queue_free()

enum Pattern { RING, SPIRAL, FLOWER, SNIPER, WALLS }
var current_pattern = Pattern.RING
var pattern_timer := 0.0
const PATTERN_SWITCH_TIME := 4.0 

const bullet_scene = preload("res://Bullet.tscn")
@onready var shoot_timer = $ShootTimer
@onready var rotater = $Rotator
@onready var anim = $AnimatedSprite2D

const rotate_speed = 180 
const shooter_timer_wait_time = 0.15 
const spawn_point_count = 8 
const radius = 50

var spiral_angle := 0.0

func _ready():
	add_to_group("boss_hurtbox")
	add_to_group("boss")
	
	if anim: anim.play("shoot")
	
	# RING and FLOWER
	var step = 2 * PI / spawn_point_count
	for i in range(spawn_point_count):
		var spawn_point = Node2D.new()
		var pos = Vector2(radius, 0).rotated(step * i)
		spawn_point.position = pos
		rotater.add_child(spawn_point)
		
	shoot_timer.wait_time = shooter_timer_wait_time
	shoot_timer.start()

func _process(delta: float) -> void:
	rotater.rotation += deg_to_rad(rotate_speed) * delta
	
	pattern_timer += delta
	if pattern_timer >= PATTERN_SWITCH_TIME:
		pattern_timer = 0
		current_pattern = (current_pattern + 1) % 5 as Pattern

func _on_shoot_timer_timeout() -> void:
	match current_pattern:
		Pattern.RING: shoot_ring()
		Pattern.SPIRAL: shoot_spiral()
		Pattern.FLOWER: shoot_flower()
		Pattern.SNIPER: shoot_sniper()
		Pattern.WALLS: shoot_walls()

# RING
func shoot_ring():
	for s in rotater.get_children():
		spawn_bullet(s.global_position, s.global_rotation)

# SPIRAL
func shoot_spiral():
	spiral_angle += 0.8 
	
	spawn_bullet(global_position, spiral_angle)
	spawn_bullet(global_position, spiral_angle + PI)

# FLOWER
func shoot_flower():
	for s in rotater.get_children():
		var wobble = sin(Time.get_ticks_msec() * 0.008) * 0.8
		spawn_bullet(s.global_position, s.global_rotation + wobble)

# SNIPER
func shoot_sniper():
	var player = get_tree().get_first_node_in_group("player")
	if player:
		var dir_to_player = (player.global_position - global_position).angle()
		spawn_bullet(global_position, dir_to_player)

# WALLS
func shoot_walls():
	var v_size = get_viewport_rect().size
	spawn_bullet(Vector2(-20, v_size.y * 0.25), 0)
	spawn_bullet(Vector2(v_size.x + 20, v_size.y * 0.25), PI)
	
	spawn_bullet(Vector2(-20, v_size.y * 0.75), 0)
	spawn_bullet(Vector2(v_size.x + 20, v_size.y * 0.75), PI)

func spawn_bullet(pos: Vector2, rot: float):
	var bullet = bullet_scene.instantiate()
	get_tree().root.add_child(bullet)
	bullet.position = pos
	bullet.rotation = rot
	

func shoot_sniper_v():
	var player = get_tree().get_first_node_in_group("player")
	if player:
		var aim_direction = (player.global_position - global_position).angle()
		
		spawn_bullet(global_position, aim_direction)
		spawn_bullet(global_position, aim_direction + 0.3)
		spawn_bullet(global_position, aim_direction - 0.3)
