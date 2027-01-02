class_name ProjectileWeapon extends Weapon
@export var projectile_Scene: PackedScene
@export var projectile_cooldown:=1.5

var cooldown = 0
func _process(delta: float) -> void:
	cooldown+=delta
	if cooldown >=projectile_cooldown && !get_parent().get_parent().freeze:
		spawn_projectile()
		cooldown = 0

func spawn_projectile():
	pass
