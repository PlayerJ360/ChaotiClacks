class_name ProjectileWeapon extends Weapon
@export var projectile_Scene: PackedScene
@export var projectile_cooldown:=1.5


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

var cooldown = 0
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	cooldown+=delta
	if cooldown >=projectile_cooldown:
		spawn_projectile()
		cooldown = 0

func spawn_projectile():
	pass
