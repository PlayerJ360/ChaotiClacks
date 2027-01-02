class_name MeleeWeapon extends Weapon

@export var damage := 1
@export var scaling_add := 1

func handle_hit(areas):
	var meball: Ball = get_parent().get_parent()
	if scaling_add > 0:
		damage = meball.scaling
	for a in areas:
		var b = a.get_parent()
		if b is Ball and not b.invinc and b != meball:
			meball.hitsuccess(scaling_add)
			b.hit(damage)
