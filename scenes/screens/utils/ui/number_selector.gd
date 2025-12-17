@tool

class_name NumberSelector extends MarginContainer

signal configuration_updated

@export var header := 'Header':
    set(value):
        header = value
        configuration_updated.emit()

@export var value_selected := 50:
    set(value):
        if value < 0:
            is_infinite = true
            return
        
        is_infinite = false
        value_selected = value
        configuration_updated.emit()

@export var allow_infinite := true:
    set(value):
        allow_infinite = value
        configuration_updated.emit()

@export var is_infinite: bool:
    set(value):
        is_infinite = value and allow_infinite
        configuration_updated.emit()

@export var max_value := 99
@export var min_value := 1

@export var step := 1

var extra_step := 0
var delta_since_last_reset_pressed_count = 0

var pressed_count := 0:
    set(value):
        if value == -1:
            pressed_count = 0
            extra_step = 0

        if value == 0:
            if pressed_count >= 4:
                extra_step += step
            else:
                extra_step = 0

        pressed_count = value

func _process(delta: float) -> void:
    if Engine.is_editor_hint():
        return
    
    delta_since_last_reset_pressed_count += delta
    
    if delta_since_last_reset_pressed_count > 1:
        pressed_count = 0
        delta_since_last_reset_pressed_count = 0

func _on_plus_pressed() -> void:
    GlobalAudio.play_normal_click()
    pressed_count += 1
    if value_selected >= max_value:
        is_infinite = true
        pressed_count = -1
        return
    
    if not is_infinite:
        value_selected += step + extra_step
    
    is_infinite = false
    value_selected = min(max_value, value_selected)
    __update_number_to_selected_value()

func _on_minus_pressed() -> void:
    GlobalAudio.play_normal_click()
    pressed_count += 1
    if value_selected <= min_value:
        is_infinite = true
        pressed_count = -1
        return
    
    if not is_infinite:
        value_selected -= step + extra_step

    is_infinite = false
    value_selected = max(min_value, value_selected)
    __update_number_to_selected_value()

func _on_number_pressed() -> void:
    GlobalAudio.play_normal_click()
    is_infinite = not is_infinite

func __update_number_to_selected_value() -> void:
    %Number.text = '%02d' % value_selected

func _on_configuration_updated() -> void:
    %Header.text = header

    if is_infinite:
        %Number.text = '∞'
    else:
        __update_number_to_selected_value()

    %Number.disabled = not allow_infinite

func get_selected_value():
    if is_infinite:
        return -1
    else:
        return value_selected
