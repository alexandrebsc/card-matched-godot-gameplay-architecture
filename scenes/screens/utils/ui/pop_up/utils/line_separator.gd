@tool

class_name LineSeparator extends MarginContainer

signal configuration_updated

@export var line_padding: int = 12:
    set(value):
        line_padding = value
        if is_ready:
            configuration_updated.emit()

@export var max_lenght: int = 0:
    set(value):
        max_lenght = value
        if is_ready:
            configuration_updated.emit()

var is_ready: bool = false

func _ready() -> void:
    if Engine.is_editor_hint():
        return

    configuration_updated.emit()
    get_tree().get_root().size_changed.connect(__adjust_line_lenght_to_the_screen)
    is_ready = true

func __adjust_line_lenght_to_the_screen():
    if get_viewport().get_visible_rect().size[0] <= line_padding:
        return

    %Line2D.clear_points()
    %Line2D.add_point(Vector2(0, 0))
    var end = get_viewport().get_visible_rect().size[0] - line_padding * 2
    
    if max_lenght > 0:
        end = min(end, max_lenght)

    %Line2D.add_point(Vector2(end, 0))
    %Line2D.position = Vector2(-end/2, 0)

func _on_configuration_updated() -> void:
    __adjust_line_lenght_to_the_screen()
