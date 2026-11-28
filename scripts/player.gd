
extends CharacterBody3D

@export var move_speed: float = 5.5
@export var jump_force: float = 5.0
@export var gravity: float = 15.0

func _physics_process(delta: float) -> void:
    var input_dir := Input.get_vector(
        "ui_left",
        "ui_right",
        "ui_up",
        "ui_down"
    )

    var direction := Vector3(input_dir.x, 0, input_dir.y)

    if direction.length() > 1.0:
        direction = direction.normalized()

    velocity.x = direction.x * move_speed
    velocity.z = direction.z * move_speed

    if not is_on_floor():
        velocity.y -= gravity * delta
    elif Input.is_action_just_pressed("ui_accept"):
        velocity.y = jump_force

    move_and_slide()
