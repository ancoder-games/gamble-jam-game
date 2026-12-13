extends Area3D
class_name ToasterKeypad

## Interactive 3D GUI
## Derived from https://github.com/godotengine/godot-demo-projects/blob/master/viewport/gui_in_3d/gui_3d.gd

@export var appear_on_ready: bool = false

@onready var subviewport: SubViewport = %SubViewport
@onready var mesh_instance: MeshInstance3D = %MeshInstance3D
@onready var ui: KeypadUI = %KeypadUI
@onready var anim: AnimationPlayer = %AnimationPlayer

var _mouse_inside: bool = false
var _last_event_pos2D: Vector2 = Vector2.ZERO
var _last_event_time: float = -1.0

func _ready() -> void:
    mesh_instance.scale = Vector3(0.001, 0.001, 0.001)
    ui.enabled = false

    if appear_on_ready:
        mesh_instance.scale = Vector3.ONE
        ui.enabled = true

func appear() -> void:
    anim.play("appear")
    await anim.animation_finished
    ui.enabled = true

func _mouse_enter() -> void:
    _mouse_inside = true
    subviewport.notification(NOTIFICATION_VP_MOUSE_ENTER)

func _mouse_exit() -> void:
    subviewport.notification(NOTIFICATION_VP_MOUSE_EXIT)
    _mouse_inside = false
    Input.set_default_cursor_shape(Input.CURSOR_ARROW)

func _unhandled_input(event: InputEvent) -> void:
    if event is InputEventMouseButton or event is InputEventMouseMotion or event is InputEventScreenDrag or event is InputEventScreenTouch:
        return
    subviewport.push_input(event)

func _input_event(_camera: Camera3D, event: InputEvent, event_position: Vector3, _normal: Vector3, _shape_idx: int) -> void:
    var quad_mesh_size: Vector2 = (mesh_instance.mesh as QuadMesh).size

    # Event position in Area3D in world coordinate space.
    var event_pos3D: Vector3 = event_position

    # Current time in seconds since engine start.
    var now: float = Time.get_ticks_msec() / 1000.0

    # Convert position to a coordinate space relative to the Area3D node.
    # NOTE: `affine_inverse()` accounts for the Area3D node's scale, rotation, and position in the scene!
    event_pos3D = mesh_instance.global_transform.affine_inverse() * event_pos3D

    # TODO: Adapt to bilboard mode or avoid completely.

    var event_pos2D: Vector2 = Vector2.ZERO

    if _mouse_inside:
        # Convert the relative event position from 3D to 2D.
        event_pos2D = Vector2(event_pos3D.x, -event_pos3D.y)

        # Right now the event position's range is the following: (-quad_size/2) -> (quad_size/2)
        # We need to convert it into the following range: -0.5 -> 0.5
        event_pos2D.x = event_pos2D.x / quad_mesh_size.x
        event_pos2D.y = event_pos2D.y / quad_mesh_size.y
        # Then we need to convert it into the following range: 0 -> 1
        event_pos2D.x += 0.5
        event_pos2D.y += 0.5

        # Finally, we convert the position to the following range: 0 -> viewport.size
        event_pos2D.x *= subviewport.size.x
        event_pos2D.y *= subviewport.size.y
        # We need to do these conversions so the event's position is in the viewport's coordinate system.

    elif _last_event_pos2D != null:
        # Fall back to the last known event position.
        event_pos2D = _last_event_pos2D

    # Set the event's position and global position.
    @warning_ignore("unsafe_property_access")
    event.position = event_pos2D
    if event is InputEventMouse:
        (event as InputEventMouse).global_position = event_pos2D

    # Calculate the relative event distance.
    if event is InputEventMouseMotion or event is InputEventScreenDrag:
        # If there is not a stored previous position, then we'll assume there is no relative motion.
        if _last_event_pos2D == null:
            (event as InputEventMouseMotion).relative = Vector2(0, 0)
        # If there is a stored previous position, then we'll calculate the relative position by subtracting
        # the previous position from the new position. This will give us the distance the event traveled from prev_pos.
        else:
            @warning_ignore("unsafe_property_access")
            event.relative = event_pos2D - _last_event_pos2D
            @warning_ignore("unsafe_property_access")
            event.velocity = event.relative / (now - _last_event_time)

    # Update _last_event_pos2D with the position we just calculated.
    _last_event_pos2D = event_pos2D

    # Update _last_event_time to current time.
    _last_event_time = now

    # Finally, send the processed input event to the viewport.
    subviewport.push_input(event)
    _update_cursor_shape()

func _update_cursor_shape() -> void:
    var shape: Control.CursorShape = Control.CURSOR_ARROW
    var control: Control = subviewport.gui_get_hovered_control()
    if control:
        var local_pos: Vector2 = control.get_global_transform_with_canvas().affine_inverse() * _last_event_pos2D
        shape = control.get_cursor_shape(local_pos)
    Input.set_default_cursor_shape(shape as Input.CursorShape)