
extends Control

var player: CharacterBody3D
var touch_index := -1
var joystick_center := Vector2.ZERO
var joystick_position := Vector2.ZERO
var joystick_radius := 75.0
var attack_button_rect := Rect2()

func _ready() -> void:
    set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    mouse_filter = Control.MOUSE_FILTER_IGNORE

    player = get_node("../../Player")

    var screen_size := get_viewport_rect().size
    joystick_center = Vector2(125, screen_size.y - 135)
    joystick_position = joystick_center

    attack_button_rect = Rect2(
        screen_size.x - 150,
        screen_size.y - 190,
        110,
        110
    )

    queue_redraw()

func _input(event: InputEvent) -> void:
    if event is InputEventScreenTouch:
        if event.pressed:
            if attack_button_rect.has_point(event.position):
                if player:
                    player.attack()
            elif event.position.x < get_viewport_rect().size.x * 0.5:
                if event.position.distance_to(joystick_center) < 150:
                    touch_index = event.index
                    update_joystick(event.position)
        elif event.index == touch_index:
            release_joystick()

    elif event is InputEventScreenDrag:
        if event.index == touch_index:
            update_joystick(event.position)

func update_joystick(pos: Vector2) -> void:
    var offset := pos - joystick_center

    if offset.length() > joystick_radius:
        offset = offset.normalized() * joystick_radius

    joystick_position = joystick_center + offset

    if player:
        player.set_mobile_direction(offset / joystick_radius)

    queue_redraw()

func release_joystick() -> void:
    touch_index = -1
    joystick_position = joystick_center

    if player:
        player.set_mobile_direction(Vector2.ZERO)

    queue_redraw()

func _draw() -> void:
    draw_circle(
        joystick_center,
        joystick_radius,
        Color(0.1, 0.1, 0.15, 0.35)
    )

    draw_arc(
        joystick_center,
        joystick_radius,
        0,
        TAU,
        64,
        Color(0.8, 0.7, 1.0, 0.65),
        3.0
    )

    draw_circle(
        joystick_position,
        32,
        Color(0.35, 0.55, 0.95, 0.85)
    )

    draw_circle(
        attack_button_rect.get_center(),
        55,
        Color(0.65, 0.12, 0.12, 0.8)
    )

    draw_arc(
        attack_button_rect.get_center(),
        55,
        0,
        TAU,
        64,
        Color(1, 0.8, 0.3, 1),
        3.0
    )

    draw_string(
        ThemeDB.fallback_font,
        attack_button_rect.get_center() + Vector2(-25, 7),
        "ATK",
        HORIZONTAL_ALIGNMENT_LEFT,
        -1,
        22,
        Color.WHITE
    )
