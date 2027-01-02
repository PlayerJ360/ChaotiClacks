class_name Ball extends RigidBody2D

@onready var healthbar = $Node/Healthbar
var health = 0
@export var debugkey :=""
@export var playernumber:=1
@export var initial_force := 250
var scaling=1
var invinc = false

func _ready():
	health = 100
	notstart()
var started = false

# Called when the node enters the scene tree for the first time.
func start() -> void:
	freeze = false 
	var dir=Vector2.ZERO # Replace with function body.
	dir=Vector2(randf_range(-2,2),randf_range(-2,2))
	apply_central_impulse(dir*initial_force)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if not started and Input.is_action_just_pressed("ui_accept"):
		start()
		started = true
	if Input.is_action_just_pressed(debugkey):
		hit(100)
	

func notstart():
	if started == false:
		freeze = true 
		
func hit(dmg):
	#if invinc: return 
	invinc = true
	health -= dmg
	print('ball '+str(playernumber)+' took '+str(dmg)+' damage')
	healthbar.health=health
	healthbar.value = health
	die()

func die():
	if health <= 0:
		queue_free()

func hitsuccess(plus):
	scaling+=plus
