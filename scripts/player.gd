extends CharacterBody3D

@export var move_speed: float = 5.5
@export var jump_force: float = 5.0
@export var gravity: float = 15.0

var mobile_direction := Vector2.ZERO
var combat_node: Node

func _ready() -> void:
    combat_node = get_node_or_null("Combat")

func set_mobile_direction(direction: Vector2) -> void:
    mobile_direction = direction

func _physics_process(delta: float) -> void:
    var keyboard_direction := Input.get_vector(
        "ui_left", "ui_right", "ui_up", "ui_down"
    )
    var input_dir := keyboard_direction
    if mobile_direction.length() > 0.1:
        input_dir = mobile_direction

    var direction := Vector3(input_dir.x, 0.0, input_dir.y).normalized()
    velocity.x = direction.x * move_speed
    velocity.z = direction.z * move_speed

    if not is_on_floor():
        velocity.y -= gravity * delta
    elif Input.is_action_just_pressed("ui_accept"):
        velocity.y = jump_force

    if Input.is_action_just_pressed("ui_select"):
        attack()

    move_and_slide()

func attack() -> void:
    if is_instance_valid(combat_node):
        combat_node.perform_attack()
