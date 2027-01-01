extends Node

const MAX_PLAYER_HP: int = 5

var player_hp: int = MAX_PLAYER_HP
var flags: Dictionary = {}
var next_spawn_id: StringName = &"default"

func set_player_hp(value: int) -> void:
	player_hp = clamp(value, 0, MAX_PLAYER_HP)

func set_flag(flag_id: StringName, value: bool = true) -> void:
	flags[flag_id] = value

func has_flag(flag_id: StringName) -> bool:
	return bool(flags.get(flag_id, false))
