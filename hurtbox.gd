extends Area2D


func _on_area_exited(area: Area2D) -> void:
	if area is Weapon: get_parent().invinc = false
