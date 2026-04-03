extends Area2D

const speed = 200

func _ready():
	add_to_group("bullets")

func _process(delta):
	position += Vector2.RIGHT.rotated(rotation) * speed * delta

func _on_visible_on_screen_notifier_2d_screen_exited():
	queue_free()
