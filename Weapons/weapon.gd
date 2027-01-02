class_name Weapon extends Area2D
var inactive = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var overlap = get_overlapping_areas()
	for area in overlap:
		if area is Weapon and not inactive:
			handle_parry()
		if area.is_in_group('Ball') and not inactive:
			#print('succ')
			handle_hit(overlap)

func handle_parry():
	get_parent().spinspeed=get_parent().spinspeed*-1

func handle_hit(areas):
	pass
