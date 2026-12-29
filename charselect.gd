extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

var allselected =[]
func _on_item_list_item_clicked(index: int, at_position: Vector2, mouse_button_index: int) -> void:
	var charname = get_node("ItemList").get_item_text(index)
	allselected+=[charname]
	print(allselected)
	


func _on_item_list_item_activated(index: int) -> void:
	pass # Replace with function body.
