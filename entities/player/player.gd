class_name Player
extends CharacterBody2D

@export var speed: float = 35.0
@export var acceleration: float = 105.0
@export var friction: float = 105.0
var facing_direction: Vector2 = Vector2.DOWN

func _physics_process(delta: float) -> void:
	var input_direction: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	if input_direction != Vector2.ZERO:
		facing_direction = input_direction
		var target_velocity: Vector2 = input_direction * speed
		velocity = velocity.move_toward(target_velocity, acceleration * delta)
	else:
		velocity = velocity.move_toward(Vector2.ZERO, friction * delta)
	
	move_and_slide()
	_update_animation()

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
const DIRECTION_NAMES: Array[String] = ["e", "se", "s", "sw", "w", "nw", "n", "ne"]

func _update_animation() -> void:
	if facing_direction == Vector2.ZERO:
		return

	var angle: float = facing_direction.angle()
	var sector: int = int(round(angle / (TAU / 8.0))) % 8
	
	if sector < 0:
		sector += 8
	
	var direction_name: String = DIRECTION_NAMES[sector]
	var next_animation: StringName = StringName("idle_" + direction_name)
	
	if animated_sprite.animation != next_animation:
		animated_sprite.play(next_animation)
