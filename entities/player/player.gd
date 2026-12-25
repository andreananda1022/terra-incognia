class_name Player
extends CharacterBody2D

@export var speed: float = 14.0
@export var acceleration: float = 90.0
@export var friction: float = 110.0

var facing_direction: Vector2 = Vector2.DOWN

func _physics_process(delta: float) -> void:
	var input_direction: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	if input_direction != Vector2.ZERO:
		facing_direction = input_direction.normalized()
		var target_velocity: Vector2 = input_direction * speed
		velocity = velocity.move_toward(target_velocity, acceleration * delta)
	else:
		velocity = velocity.move_toward(Vector2.ZERO, friction * delta)
	
	move_and_slide()
