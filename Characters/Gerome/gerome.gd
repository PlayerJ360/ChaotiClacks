class_name Gerome extends Ball

@export var gerome_speed := 2000.0

func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	if state.linear_velocity.length_squared() > 0.001:
		state.linear_velocity = state.linear_velocity.normalized() * gerome_speed
