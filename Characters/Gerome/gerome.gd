class_name Gerome extends Ball

const EXPLOSION = preload("uid://c0npwrnbp5xcx")

@onready var hitstop:ColorRect = $Node/hitstop
@onready var hitstop_sound:AudioStreamPlayer = $Node/hitstop/sound
@onready var hitstop_end:AudioStreamPlayer = $Node/hitstop/end_sound

@export var gerome_speed := 2000.0

func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	if state.linear_velocity.length_squared() > 0.001:
		state.linear_velocity = state.linear_velocity.normalized() * gerome_speed

func hitsuccess(_plus:float):
	var new_boom:GPUParticles2D = EXPLOSION.instantiate()
	get_parent().add_child(new_boom)
	new_boom.emitting = true
	new_boom.finished.connect(func():
		new_boom.queue_free())

	hitstop_sound.play()
	hitstop_end.stop()
	hitstop.visible = true
	get_tree().paused = true
	get_tree().create_timer(.2).timeout.connect(func():
		get_tree().paused = false
		hitstop.visible = false
		hitstop_end.play()
	)
