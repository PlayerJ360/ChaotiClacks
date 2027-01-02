class_name MeleeWeapon extends Weapon

func handle_hit(areas):
	var meball: Ball = get_parent().get_parent()
	var dmg = 1
	if 'scaling' in meball:
		dmg = meball.scaling
	for a in areas:
		var b = a.get_parent()
		if b is Ball and not b.invinc and b != meball:
			b.hit(dmg)
			meball.hitsuccess(1)
