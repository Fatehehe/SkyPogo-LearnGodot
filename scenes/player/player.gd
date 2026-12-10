class_name Player
extends CharacterBody3D

const JUMO_FORCE : float = 32.0
const GRAVITY: float = 60.0

#var _gravity : float = ProjectSettings.get_setting("physics/3d/default_gravity")
@onready var animation_player: AnimationPlayer = $"character-female-a2/AnimationPlayer"

func _physics_process(delta: float) -> void:
	handle_gravity(delta)
	move_and_slide()
	handle_animation()
	
func handle_animation() -> void:
	if velocity.y > 0:
		animation_player.play("jump")
	else:
		animation_player.play("fall")

func handle_gravity(delta: float)-> void:
		velocity.y -= GRAVITY * delta
		if(is_on_floor()):
			velocity.y = JUMO_FORCE
