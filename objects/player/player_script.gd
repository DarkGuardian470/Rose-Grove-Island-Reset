class_name Player_Controls
extends CharacterBody2D

const SPEED_WALK = 4000
const SPEED_RUN  = SPEED_WALK * 2

@onready var sprites = {
	"base" : $BaseSprite,
	"arms" : $BaseSprite/ArmsSprite,
}
@export var ui: PlayerUI

enum PlayerState {
	IDLE,
	WALK,
	RUN,
}
enum SpriteFacing {
	UP,
	RIGHT,
	DOWN,
}

# PlayerState, SpriteFacing -> Animation
const ANIMATIONS = [
	[
		StringName("idle_up"   ),
		StringName("idle_right"),
		StringName("idle_down" ),
	],[
		StringName("walk_up"   ),
		StringName("walk_right"),
		StringName("walk_down" ),
	],[
		StringName( "run_up"   ),
		StringName( "run_right"),
		StringName( "run_down" ),
	],
]
var current_state: PlayerState  = PlayerState.IDLE
var sprite_facing: SpriteFacing = SpriteFacing.DOWN
var is_sprinting:  bool			= false

func _ready() -> void:
	if not ui: OS.alert("No UI has been set for the Player in Scene: " + get_tree().current_scene.name, "Scene Error")

func get_inputs(delta: float) -> void:
	if Input.is_action_just_pressed("toggle_inventory"): ui.inventory.toggle()
	
	var input_direction = Input.get_vector(
		"move_left", "move_right",
		"move_up",   "move_down",
	)
	
	if velocity.is_zero_approx(): # not moving
		current_state = PlayerState.IDLE
	
	is_sprinting = Input.is_action_pressed("sprint")
	velocity = input_direction * (SPEED_RUN if is_sprinting else SPEED_WALK) * delta

func animate_movement() -> void:
	if velocity.is_zero_approx(): # not moving
		for sprite in sprites.values():
			sprite.play(ANIMATIONS[PlayerState.IDLE][sprite_facing])
		return
		
	# Else
	match Directions.Movement.from_vector(velocity):
		"N":
			sprite_facing = SpriteFacing.UP

		"S":
			sprite_facing = SpriteFacing.DOWN

		"NE", "E", "SE":
			sprite_facing = SpriteFacing.RIGHT
			if sprites["base"].flip_h:
				sprite_flip_h(false)
			
		"NW", "W", "SW":
			sprite_facing = SpriteFacing.RIGHT
			if !sprites["base"].flip_h:
				sprite_flip_h(true)
			
	# Then
	for sprite in sprites.values():
		sprite.play(ANIMATIONS[PlayerState.RUN if is_sprinting else PlayerState.WALK][sprite_facing])

func sprite_flip_h(set_flip : bool):
	for sprite in sprites.values():
		sprite.flip_h = set_flip
		

func _physics_process(delta: float) -> void:
	get_inputs(delta)
	animate_movement()
	move_and_slide()

#Inventory Handling
func collect(item):
	ui.inventory.insert(item)
