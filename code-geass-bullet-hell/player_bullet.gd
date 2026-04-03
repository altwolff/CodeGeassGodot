extends Area2D

const SPEED = 800.0

func _process(delta):
	position += Vector2.RIGHT.rotated(rotation) * SPEED * delta

func _on_area_entered(area):
	if area.is_in_group("boss_hurtbox") or area.get_parent().is_in_group("boss_hurtbox"):
		
		var target = area
		if not target.has_method("take_damage"):
			target = area.get_parent()
			
		if target.has_method("take_damage"):
			target.take_damage(3)
			queue_free()
