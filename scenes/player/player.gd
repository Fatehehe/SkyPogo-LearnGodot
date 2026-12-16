class_name Player
extends CharacterBody3D

const JUMO_FORCE : float = 32.0
const GRAVITY: float = 60.0
const ROTATION_SPEED: float = 4.0
const MOVE_SPEED: float = 3.5
const FALL_OFF_MARGIN: float = 20.0

#var _gravity : float = ProjectSettings.get_setting("physics/3d/default_gravity")
@onready var animation_player: AnimationPlayer = $"character-female-a2/AnimationPlayer"
@onready var fall_sound: AudioStreamPlayer = $FallSound

var _fall_of_y : float = 0.0
var _fell_off : bool = false
var _best_height : float = 0.0

func _ready() -> void:
	_fall_of_y = position.y - FALL_OFF_MARGIN
	
func _physics_process(delta: float) -> void:
	handle_gravity(delta)
	handle_movement(delta)
	handle_rotation(delta)
	move_and_slide()
	handle_animation()
	update_height()
	handle_fall()

func update_height() -> void:
	if position.y > _best_height:
		_best_height = position.y
		SignalHub.emit_new_height(int(_best_height))

func handle_fall() -> void:
	if not _fell_off and position.y < _fall_of_y:
		_fell_off = true
		fall_sound.play()
	
func handle_rotation(delta: float) -> void:
	if Input.is_action_pressed("ui_left"):
		rotate_y(ROTATION_SPEED * delta)
	if Input.is_action_pressed("ui_right"):
		rotate_y(-ROTATION_SPEED * delta)

func handle_movement(delta: float) -> void:
	var forward : Vector3 = transform.basis.z * Input.get_action_strength("ui_up")
	velocity.x = forward.x * MOVE_SPEED
	velocity.z = forward.z * MOVE_SPEED
	
func handle_animation() -> void:
	if velocity.y > 0:
		animation_player.play("jump")
	else:
		animation_player.play("fall")

func handle_gravity(delta: float)-> void:
		velocity.y -= GRAVITY * delta
		if(is_on_floor()):
			velocity.y = JUMO_FORCE

func _on_fall_sound_finished() -> void:
	SignalHub.emit_game_over()
	print("Game Over")
