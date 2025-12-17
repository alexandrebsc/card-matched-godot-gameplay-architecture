@tool

class_name PopUp extends Control

signal ok
signal yes
signal no

signal configuration_updated

enum PopUpMode {
    YES_NO,
    OK,
}

const MESSAGE_PADDING = 36 * 2

@export var message_label_scene: PackedScene
@export var line_separator_scene: PackedScene

@export var title: String = 'test':
    set(value):
        title = value
        if is_ready:
            configuration_updated.emit()

@export var messages: PackedStringArray = ['test', 'test']:
    set(value):
        messages = value
        if is_ready:
            configuration_updated.emit()

@export var mode: PopUpMode = PopUpMode.OK:
    set(value):
        mode = value
        if is_ready:
            configuration_updated.emit()

var is_ready: bool = false

func _ready() -> void:
    is_ready = true
    
    if Engine.is_editor_hint():
        return
    
    configuration_updated.emit()
    get_tree().get_root().size_changed.connect(__adjust_messages_min_size)

func __adjust_messages_min_size():
    for child in %Messages.get_children():
        if child is PopUpLabel:
            child.custom_minimum_size = Vector2(
                    get_viewport().get_visible_rect().size[0] - MESSAGE_PADDING,
                    0
            )

    __adjust_lines_max_size()

func __adjust_lines_max_size():
    const AVERAGE_CHAR_LENGTH = 35
    var max_message_size: int = 0

    for child in %Messages.get_children():
        if child is PopUpLabel:
            var message_size = child.text.length() * AVERAGE_CHAR_LENGTH
            max_message_size = max(message_size, max_message_size)

    for child in %Messages.get_children():
        if child is LineSeparator:
            child.max_lenght = max_message_size

func _on_yes_pressed() -> void:
    GlobalAudio.play_normal_click()
    yes.emit()

func _on_no_pressed() -> void:
    GlobalAudio.play_normal_click()
    no.emit()

func _on_ok_pressed() -> void:
    GlobalAudio.play_normal_click()
    ok.emit()

func _on_configuration_updated() -> void:
    %Title.text = title
    __update_messages()
    __update_visible_buttons()

func __update_messages() -> void:
    for child in %Messages.get_children():
        child.queue_free()
    __add_messages()
    __adjust_messages_min_size()

func __add_messages() -> void:
    var is_first = true
    for message_str in messages:
        if not is_first:
            var line := line_separator_scene.instantiate()
            %Messages.add_child(line)

        var message := message_label_scene.instantiate()
        message.text = message_str
        %Messages.add_child(message)

        is_first = false

func __update_visible_buttons() -> void:
    __make_all_buttons_invisible()

    if mode == PopUpMode.OK:
        %Ok.visible = true
    if mode == PopUpMode.YES_NO:
        %No.visible = true
        %Yes.visible = true

func __make_all_buttons_invisible() -> void:
    for child: Button in %LowerButtons.get_children():
        child.visible = false
