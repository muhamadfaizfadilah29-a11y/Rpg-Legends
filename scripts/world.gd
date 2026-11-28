extends Node3D

const ENEMY_SCENE: PackedScene = preload("res://scenes/enemy.tscn")

var mission_completed := false
var player_level := 1
var player_xp := 0

func _ready() -> void:
    spawn_enemies()
    print("FAIZ RPG: dunia dan musuh berhasil dimuat.")

func spawn_enemies() -> void:
    var spawn_positions := [
        Vector3(-8, 0, -10),
        Vector3(-4, 0, -13),
        Vector3(0, 0, -15),
        Vector3(5, 0, -12),
        Vector3(9, 0, -9)
    ]

    for spawn_position in spawn_positions:
        var enemy := ENEMY_SCENE.instantiate()
        add_child(enemy)
        enemy.global_position = spawn_position

func complete_mission() -> void:
    if not mission_completed:
        mission_completed = true
        player_xp += 100
        print("MISI SELESAI! XP +100")
