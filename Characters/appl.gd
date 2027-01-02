extends CharacterBody2D

var direction = Vector2.ZERO
var speed = 300
var size = 0.25
var player = 0
var damage = 1

func _physics_process(delta: float) -> void:
	velocity = direction*speed
	if is_on_wall():
		$Timer.start()
		speed = 0
	move_and_slide()


func _on_timer_timeout() -> void:
	if size <0.75:
		size = size+.25
		$Area2D/CollisionShape2D.shape.radius += 8
		$Sprite2D.scale = Vector2(size,size)
		damage +=2


func _on_area_2d_body_entered(body: Node2D) -> void:
	if "playernumber" in body:
		if body.playernumber!=player:
			await get_tree().create_timer(0.05).timeout
			splosion()

func splosion():
	var overlap = $Area2D.get_overlapping_bodies()
	for body in overlap:
		if "playernumber" in body:
			if body.playernumber!=player:
				body.hit(damage)
				var balls = get_tree().get_nodes_in_group("Ball")
				for Ball in balls:
					if 'playernumber' in Ball:
						if Ball.playernumber==player:
							Ball.hitsuccess(1)
	queue_free()
