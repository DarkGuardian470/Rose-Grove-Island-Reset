class_name InventorySlot
extends Panel

@onready var item_display = $ItemDisplay
@onready var count_label  = $CountLabel

var slot_pos: Vector2i
var item	: Item
var count	: int = 0:
	set(value):
		count = value
		if is_node_ready():
			count_label.text = str(count)

func _ready() -> void:
	count_label.text = str(count)

func _setup(x, y) -> void:	
	slot_pos = Vector2i(x, y)
	count = 0

func add(new_item: Item, num: int) -> Dictionary:
	var old = {
		"new_item" : item,
		"num"	   : count,
	}
	
	item  = new_item
	count = num
	
	return old
