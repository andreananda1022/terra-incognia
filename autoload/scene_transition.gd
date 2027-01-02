extends CanvasLayer

var is_busy := false
var _fade_rect: ColorRect

func _ready() -> void:
	layer = 100
	_fade_rect = ColorRect.new()
	_fade_rect.color = Color.BLACK
	_fade_rect.modulate.a = 0.0
	_fade_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(_fade_rect)
	_fade_rect.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

func change_scene(path: String, spawn_id: StringName) -> void:
	if is_busy:
		return
	is_busy = true
	await _fade(1.0)

	var error := get_tree().change_scene_to_file(path)
	if error != OK:
		push_error("Gagal pindah scene: " + error_string(error))
		var old_player := get_tree().get_first_node_in_group(&"player")
		if old_player:
			old_player.set_control_enabled(true)
		await _fade(0.0)
		is_busy = false
		return

	await get_tree().scene_changed  # tunggu map baru benar-benar siap

	var player := get_tree().get_first_node_in_group(&"player") as Node2D
	if player:
		player.set_control_enabled(false)
		_place_player(player, spawn_id)

	await _fade(0.0)
	if player:
		player.set_control_enabled(true)
	is_busy = false

func _place_player(player: Node2D, spawn_id: StringName) -> void:
	for marker: Marker2D in get_tree().get_nodes_in_group(&"spawn_points"):
		if marker.name == spawn_id:
			player.global_position = marker.global_position
			player.reset_physics_interpolation()
			var camera := player.get_node_or_null(^"Camera2D") as Camera2D
			if camera:
				camera.reset_smoothing()
			return
	push_warning("Spawn point tidak ditemukan: " + spawn_id)

func _fade(alpha: float) -> void:
	var tween := create_tween()
	tween.tween_property(_fade_rect, "modulate:a", alpha, 0.3)
	await tween.finished
