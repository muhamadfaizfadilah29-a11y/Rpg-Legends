
extends Control

var player: CharacterBody3D
var touch_index := -1
var joystick_center := Vector2.ZERO
var joystick_position := Vector2.ZERO
var joystick_radius := 75.0
var joystick_active := false

func _ready() -> void:
    set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    mouse_filter = Control.MOUSE_FILTER_IGNORE
    player = get_node("../../Player")
    joystick_center = Vector2(125, get_viewport_rect().size.y - 135)
    joystick_position = joystick_center
    queue_redraw()

func _input(event: InputEvent) -> void:
    if event is InputEventScreenTouch:
        if event.pressed:
            if event.position.x < get_viewport_rect().size.x * 0.5:
                if event.position.distance_to(joystick_center) < 150:
                    touch_index = event.index
                    joystick_active = true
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

    var direction := offset / joystick_radius

    if player:
        player.set_mobile_direction(direction)

    queue_redraw()

func release_joystick() -> void:
    touch_index = -1
    joystick_active = false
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

    draw_arc(
        joystick_position,
        32,
        0,
        TAU,
        48,
        Color(1, 1, 1, 0.9),
        2.0
    )
