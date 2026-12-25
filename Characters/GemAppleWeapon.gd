extends ProjectileWeapon

func spawn_projectile():
	var p = projectile_Scene.instantiate()
	p.global_position = global_position
	get_tree().root.add_child(p)
	var dir = get_parent().get_parent().global_position.direction_to(global_position)
	p.direction = dir                
	p.player = get_parent().get_parent().playernumber
	p.damage = get_parent().get_parent().scaling
