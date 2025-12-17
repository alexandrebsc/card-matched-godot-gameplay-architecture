@tool
extends Polygon2D

signal clicked

func _get_configuration_warnings():
    if not polygon:
        return ["Must initialize property 'polygon'."]
    if polygon.size() != 4:
        return ["Polygon must have four points exactly."]

    return []

func _ready() -> void:
    if Engine.is_editor_hint():
        return
    
    visible = false

func _input(event):
    if event.is_action_pressed(&'click'):
        var _event: InputEventMouseButton = event
        var local_event_pos := get_global_transform().affine_inverse() * _event.position

        if is_vector_in_click_area(local_event_pos):
            clicked.emit()

func is_vector_in_click_area(pos: Vector2) -> bool:
    var boundary := get_click_area_boundary()

    return (
        pos.y > boundary.up and 
        pos.y < boundary.dn and
        pos.x < boundary.right and 
        pos.x > boundary.left
    )

func get_click_area_boundary() -> Dictionary:
    var boundary := {
            up = polygon[0].y,
            dn = polygon[0].y,
            left = polygon[0].x,
            right = polygon[0].x,
        }

    for point in polygon:
        boundary = {
            up = min(point.y, boundary.up),
            dn = max(point.y, boundary.dn),
            left = min(point.x, boundary.left),
            right = max(point.x, boundary.right),
        }

    return boundary