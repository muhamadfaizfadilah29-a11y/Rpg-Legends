
extends CharacterBody3D

@export var health: int = 100
@export var move_speed: float = 2.5
@export var detection_range: float = 12.0

var player: Node3D
var gravity: float = 15.0

func _ready() -> void:
    player = get_tree().current_scene.get_node_or_null("Player")

func _physics_process(delta: float) -> void:
    if not is_instance_valid(player):
        return

    var distance := global_position.distance_to(player.global_position)

    if distance <= detection_range:
        var direction := player.global_position - global_position
        direction.y = 0
        direction = direction.normalized()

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

    if health <= 0:
        queue_free()
        print("MUSUH DIKALAHKAN!")
