@tool

class_name StripBackgroundLabel extends Control

signal configuration_updated

enum StripColors {
    LIGHT,
    DARK,
    NONE,
}

const StripColorsDict = {
    StripColors.NONE: Color(0.0, 0.0, 0.0, 0.0),
    StripColors.LIGHT: Color(0.11, 0.11, 0.11, 0.58),
    StripColors.DARK: Color(0.11, 0.11, 0.11, 0.8),
}

@export var alllow_auto_custom_minimum_size: bool = true:
    set(value):
        alllow_auto_custom_minimum_size = value
        if value:
            auto_wrap = false
        configuration_updated.emit()

@export var auto_wrap: bool = false:
    set(value):
        auto_wrap = value
        if value:
            alllow_auto_custom_minimum_size = false
        configuration_updated.emit()

@export var h_padding_with_autowrap = 24 * 2:
    set(value):
        h_padding_with_autowrap = value
        configuration_updated.emit()

@export var v_padding_with_autowrap = 24 * 2:
    set(value):
        v_padding_with_autowrap = value
        configuration_updated.emit()

@export var line_space = 3:
    set(value):
        line_space = value
        configuration_updated.emit()

@export var background_color: StripColors = StripColors.DARK:
    set(value):
        background_color = value
        configuration_updated.emit()

@export var text: String = 'test':
    set(value):
        text = value
        configuration_updated.emit()

@export var font_size: int = 70:
    set(value):
        font_size = value
        configuration_updated.emit()

var callable_queue = CallableQueue.new()
var last_line_count: int = 0

func _ready() -> void:
    if auto_wrap:
        _adjust_messages_min_size()

    if get_viewport().size_changed.is_connected(_adjust_messages_min_size):
        if not auto_wrap:
            get_viewport().size_changed.disconnect(_adjust_messages_min_size)
    else:
        if auto_wrap:
            get_viewport().size_changed.connect(_adjust_messages_min_size)

func _process(_delta):
    if auto_wrap and last_line_count != %Label.get_line_count():
        _adjust_messages_min_size()
        last_line_count = %Label.get_line_count()

func _adjust_messages_min_size():
    custom_minimum_size = Vector2(
            get_viewport().get_visible_rect().size[0],
            (%Label.get_line_count() * (font_size + line_space)) + v_padding_with_autowrap
    )

    %Label.custom_minimum_size = Vector2(
            get_viewport().get_visible_rect().size[0] - h_padding_with_autowrap,
            0
    )

func _on_configuration_updated() -> void:
    %ColorRect.color = StripColorsDict[background_color]
    %Label.text = text
    %Label.add_theme_font_size_override('font_size', font_size)
    %Label.add_theme_constant_override('line_spacing', line_space)

    if auto_wrap:
        %Label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    else:
        %Label.autowrap_mode = TextServer.AUTOWRAP_OFF

    if alllow_auto_custom_minimum_size:
        custom_minimum_size = Vector2(0, font_size + 8)
