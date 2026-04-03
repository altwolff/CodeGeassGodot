extends CanvasLayer

func _process(_delta):
	$TimerLabel.text = "TIME: " + GameStats.get_time_string()

	var p = get_tree().get_first_node_in_group("player")
	if is_instance_valid(p):
		$HPLabel.text = "Lelouch HP: " + str(p.health)

	var boss = get_tree().get_first_node_in_group("boss")
	if is_instance_valid(boss):
		var display_boss_hp = max(0, boss.boss_health)
		$BossLabel.text = "Arthur HP: " + str(display_boss_hp)
