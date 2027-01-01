extends Node

func change_to(scene_path: String, spawn_id: StringName) -> void:
	GameState.next_spawn_id = spawn_id
	
	var error: Error = get_tree().change_scene_to_file(scene_path)
	
	if error != OK:
		push_error("Failed to change scene: " + scene_path)
