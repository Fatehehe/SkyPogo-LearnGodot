class_name Platform
extends Node3D

#signal new_platform(platform_pos: Vector3)

@export var wait_time : float = 4.0

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var timer: Timer = $Timer
@onready var land_effect: AudioStreamPlayer = $LandEffect

var _is_hit : bool = false

func _on_timer_timeout() -> void:
	animation_player.play("vanish")

func _on_animation_finished(anim_name: StringName) -> void:
	if(anim_name == "vanish"):
		queue_free()

func _on_area_3d_body_entered(body: Node3D) -> void:
	if body is Player and not _is_hit :
		_is_hit = true
		timer.start(wait_time * randf_range(0.75, 1.2))
		#print("body entered ", body.name)
		#print(timer.wait_time)
		#new_platform.emit(position)
		land_effect.play()
		SignalHub.emit_new_platform(position)
		
