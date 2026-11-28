
extends Node3D

var enemy_health := 100
var mission_completed := false
var player_level := 1
var player_xp := 0

func _ready() -> void:
    create_world()
    create_enemies()
    print("FAIZ RPG WORLD LOADED")

func create_world() -> void:
    var ground := MeshInstance3D.new()
    var mesh := PlaneMesh.new()
    mesh.size = Vector2(100, 100)
    ground.mesh = mesh

    var material := StandardMaterial3D.new()
    material.albedo_color = Color(0.12, 0.32, 0.16)
    ground.material_override = material
    add_child(ground)

func create_enemies() -> void:
    for i in range(5):
        var enemy := MeshInstance3D.new()
        var body := CapsuleMesh.new()
        body.radius = 0.4
        body.height = 1.8
        enemy.mesh = body
        enemy.position = Vector3(i * 4.0 - 8.0, 0.9, -10)

        var material := StandardMaterial3D.new()
        material.albedo_color = Color(0.65, 0.08, 0.08)
        enemy.material_override = material
        add_child(enemy)

func complete_mission() -> void:
    if not mission_completed:
        mission_completed = true
        player_xp += 100
        print("MISI SELESAI! XP +100")
