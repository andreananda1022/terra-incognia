class_name Portal
extends Area2D

@export_file("*.tscn") var target_scene: String
@export var target_spawn: StringName

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var prompt: Label = $PromptLabel

var _player: Node2D
var _used: bool = false

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	prompt.hide()

func _unhandled_input(event: InputEvent) -> void:
	if _player == null or _used or SceneTransition.is_busy:
		return

	if event.is_action_pressed(&"interact"):
		get_viewport().set_input_as_handled()
		_activate()

func _activate() -> void:
	if not ResourceLoader.exists(target_scene):
		push_error("Scene tujua portal tidak valid: " + target_scene)
		return

	_used = true
	prompt.hide()
	_player.set_control_enabled(false)
	
	animated_sprite.play(&"active")
	await animated_sprite.animation_finished

	SceneTransition.change_scene(target_scene, target_spawn)

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group(&"player"):
		_player = body
		prompt.show()

func _on_body_exited(body: Node2D) -> void:
	if body == _player:
		_player = null
		prompt.hide()
