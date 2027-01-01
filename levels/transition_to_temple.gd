extends Area2D

@export_file("*.tscn") var target_scene: String

@export var target_spawn_id: StringName = &"from_test_map"

var is_transitioning: bool = false

func _on_body_entered(body: Node2D) -> void:
	print("ENTERED: ", body.name, body.get_groups())
	if is_transitioning:
		return

	if not body.is_in_group("player"):
		return

	is_transitioning = true
	
	SceneChanger.call_deferred(
		"change_to",
		target_scene,
		target_spawn_id
	)
