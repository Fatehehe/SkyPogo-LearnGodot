extends Node

@export var platform_scene: PackedScene

func on_spawn_platform(old_platform_pos : Vector3) -> void:
	#print("old_platform_pos %v: " % old_platform_pos)
	var new_platform: Platform = platform_scene.instantiate()
	new_platform.position = old_platform_pos + Vector3(2, 2, -2)
	add_child(new_platform)
