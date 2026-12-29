class_name MeleeWeapon extends Weapon


# Called when the node enters the scene tree for the first time.
func handle_hit(areas):
	var meball: Ball = get_parent().get_parent()
	var dmg = 1
	if 'scaling' in meball:
		#print('lala')
		dmg = 1+meball.scaling
	for a in areas:
		var b = a.get_parent()
		if b is Ball and not b.invinc:
			b.hit(dmg)
			meball.hitsuccess(1)
