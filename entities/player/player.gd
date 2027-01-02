class_name Player
extends CharacterBody2D

@export var speed: float = 80.0
@export var acceleration: float = 240.0
@export var friction: float = 240.0

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

var facing_direction: Vector2 = Vector2.DOWN

func _physics_process(delta: float) -> void:
	var input_direction: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	if input_direction != Vector2.ZERO:
		facing_direction = _quantize_direction(input_direction)
		var target_velocity: Vector2 = input_direction * speed
		velocity = velocity.move_toward(target_velocity, acceleration * delta)
	else:
		velocity = velocity.move_toward(Vector2.ZERO, friction * delta)
	
	move_and_slide()
	_update_animation()

func _quantize_direction(input_direction: Vector2) -> Vector2:
	if abs(input_direction.x) > abs(input_direction.y):
		return Vector2.RIGHT if input_direction.x > 0.0  else Vector2.LEFT

	return Vector2.DOWN if input_direction.y > 0.0 else Vector2.UP

func _update_animation() -> void:
	if animated_sprite == null:
		return

	var is_moving: bool = velocity.length() > 2.0
	var state: String = "walk" if is_moving else "idle"
	
	if facing_direction == Vector2.LEFT:
		animated_sprite.play("%s_left" % state)
	elif facing_direction == Vector2.RIGHT:
		animated_sprite.play("%s_right" % state)
	elif facing_direction == Vector2.UP:
		animated_sprite.play("%s_up" % state)
	elif facing_direction == Vector2.DOWN:
		animated_sprite.play("%s_down" % state)

func set_control_enabled(enabled: bool) -> void:
	set_physics_process(enabled)
	if not enabled:
		velocity = Vector2.ZERO
		animated_sprite.play(&"idle_down")
