extends CharacterBody3D

@export var health: int = 100
@export var move_speed: float = 2.2
@export var detection_range: float = 12.0
@export var gravity: float = 15.0

var player: Node3D

func _ready() -> void:
    add_to_group("enemies")
    player = get_tree().current_scene.get_node_or_null("Player")

func _physics_process(delta: float) -> void:
    if not is_instance_valid(player):
        player = get_tree().current_scene.get_node_or_null("Player")

    if is_instance_valid(player):
        var offset := player.global_position - global_position
        offset.y = 0.0

        if offset.length() <= detection_range and offset.length() > 1.4:
            var direction := offset.normalized()
            velocity.x = direction.x * move_speed
            velocity.z = direction.z * move_speed
        else:
            velocity.x = move_toward(velocity.x, 0.0, move_speed)
            velocity.z = move_toward(velocity.z, 0.0, move_speed)

    if not is_on_floor():
        velocity.y -= gravity * delta

    move_and_slide()

func take_damage(amount: int) -> void:
    health -= amount
    print("HP musuh: ", maxi(health, 0))
    if health <= 0:
        print("MUSUH DIKALAHKAN!")
        queue_free()
