extends Node2D

@onready var player: Node2D = $Player
@onready var spawn_points: Node2D = $SpawnPoints

func _ready() -> void:
	var spawn: Marker2D = spawn_points.get_node_or_null(
		NodePath(String(GameState.next_spawn_id))
	) as Marker2D
	
	if spawn != null:
		player.global_position = spawn.global_position
	else:
		push_warning("Spawn point not found!")
	
	GameState.next_spawn_id = &"default"
	
	print("Current HP: ", GameState.player_hp)
