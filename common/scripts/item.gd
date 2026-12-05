class_name Item
extends Resource

enum Types {Food, Seed, Tool, Weapon}

@export var name: StringName
@export var type: Types
@export var icon: Texture2D
@export var size: int

@export_group("Files")
@export_dir var path
