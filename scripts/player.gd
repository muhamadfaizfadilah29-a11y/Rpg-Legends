
extends CharacterBody3D

@export var move_speed: float = 5.5
@export var jump_force: float = 5.0
@export var gravity: float = 15.0

var mobile_direction := Vector2.ZERO
var is_attacking := false
var attack_cooldown := 0.0

func set_mobile_direction(direction: Vector2) -> void:
    mobile_direction = direction

func _physics_process(delta: float) -> void:
    var keyboard_direction := Input.get_vector(
        "ui_left",
        "ui_right",
        "ui_up",
        "ui_down"
    )

    var input_dir := keyboard_direction

    if mobile_direction.length() > 0.1:
        input_dir = mobile_direction

    var direction := Vector3(input_dir.x, 0, input_dir.y)
    direction = direction.normalized()

    velocity.x = direction.x * move_speed
    velocity.z = direction.z * move_speed

    if not is_on_floor():
        velocity.y -= gravity * delta
    elif Input.is_action_just_pressed("ui_accept"):
        velocity.y = jump_force

    if attack_cooldown > 0:
        attack_cooldown -= delta

    if Input.is_action_just_pressed("ui_select"):
        attack()

    move_and_slide()

func attack() -> void:
    if attack_cooldown > 0:
        return

    is_attacking = true
    attack_cooldown = 0.7

    print("FAIZ menggunakan Pedang Legendaris!")

    await get_tree().create_timer(0.25).timeout
    is_attacking = false
