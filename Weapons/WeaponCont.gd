class_name WeaponController extends Node2D
@export var weapon: Node2D
@export var spinspeed=7.5

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	rotate(spinspeed*delta)
