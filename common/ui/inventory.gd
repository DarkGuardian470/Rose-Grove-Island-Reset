@tool
class_name Inventory
extends Control

@onready var slot_cont: GridContainer = $Background/GridContainer

@export var slot_scene: PackedScene
@export var col_num: int = 5
@export var row_num: int = 10
@export_tool_button("Refresh Slots", "Reload") var refresh_button = _build_slots
var items = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_build_slots()
	visible = false
	
func _build_slots() -> void:
	# remove previous children
	for child in slot_cont.get_children():
		child.queue_free() 
	slot_cont.columns = col_num
	
	# if inventory slot scene is empty stop
	if not slot_scene: return
	
	for x in col_num:
		items.append([])
		
		for y in row_num:
			var slot_inst = slot_scene.instantiate()
			slot_cont.add_child(slot_inst)
			if not Engine.is_editor_hint(): # if game running / not in editor
				slot_inst._setup(x, y)
				items.append(slot_inst)

func toggle() -> bool:
	visible = !visible
	return visible
