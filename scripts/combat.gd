extends Node

@export var attack_range: float = 3.0
@export var attack_damage: int = 35
@export var attack_cooldown: float = 0.7

var player: CharacterBody3D
var cooldown_left := 0.0

func _ready() -> void:
    player = get_parent() as CharacterBody3D

func _process(delta: float) -> void:
    cooldown_left = maxf(0.0, cooldown_left - delta)

func perform_attack() -> void:
    if cooldown_left > 0.0 or not is_instance_valid(player):
        return

    cooldown_left = attack_cooldown
    var hit_count := 0

    for enemy in get_tree().get_nodes_in_group("enemies"):
        if not is_instance_valid(enemy):
            continue
        if player.global_position.distance_to(enemy.global_position) <= attack_range:
            if enemy.has_method("take_damage"):
                enemy.take_damage(attack_damage)
                hit_count += 1

    print("Serangan pedang! Musuh terkena: ", hit_count)
