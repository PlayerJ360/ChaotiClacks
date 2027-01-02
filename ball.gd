class_name Ball extends RigidBody2D

@onready var healthbar = $Node/Healthbar
var health = 0
@export var debugkey :=""
@export var playernumber:=1
@export var initial_force := 250
var scaling = 1
var invinc = false

var started = false
func _ready():
	health = 100
	if started == false:
		freeze = true 

func start() -> void:
	freeze = false 
	var dir=Vector2.ZERO
	dir=Vector2.from_angle(randf_range(-PI, PI)).normalized()
	apply_central_impulse(dir*initial_force)

func _process(_delta: float) -> void:
	if not started and Input.is_action_just_pressed("ui_accept"):
		start()
		started = true
	if Input.is_action_just_pressed(debugkey):
		hit(100)

func _physics_process(_delta):
	# i KNOW this is a shitty solution but it WORKS OKAY
	if abs(position.x) >= 300.:
		position.x = sign(position.x) * 299.
	if abs(position.y) >= 300.:
		position.y = sign(position.y) * 299.

func hit(damage:int):
	invinc = true
	health -= damage
	print(str('ball ',playernumber,' took ',damage,' damage'))
	healthbar.health = health
	healthbar.value = health
	die()

func die():
	if health <= 0:
		queue_free()

func hitsuccess(plus:float):
	scaling += plus
