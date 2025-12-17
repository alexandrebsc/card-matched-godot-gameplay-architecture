@tool

class_name WikiScreen extends Screen

signal configuration_updated

@export var strip_background_label: PackedScene

## Must trigger to update all tutorials. NOTE: They are only updated on the editor. During run time, no tutorial is add, so it must be activated to persist any tutorial modifications.
@export var trigger_update_tutorials_list: bool = false:
    set(value):
        trigger_update_tutorials_list = value
        configuration_updated.emit()
        trigger_update_tutorials_list = false

func add_all_tutorials() -> void:
    for tutorial_type in TutorialsConstants.AllTutorialTypes:
        for tutorial in TutorialsConstants.MAP_TUTORIALS_BY_TYPE[tutorial_type].values():
            add_tutorial(tutorial)
            
    %VBoxContainer.move_child(%PaddingDn, %VBoxContainer.get_child_count() - 1)
    print('Wiki tutorials have been updated!!')

func add_tutorial(tutorial: Dictionary) -> void:
    var title_node := __get_title_label(tutorial[TutorialsConstants.TutorialDictKeys.WIKI_TITLE])
    %VBoxContainer.add_child(title_node)
    title_node.owner = get_tree().edited_scene_root
    
    for message in tutorial[TutorialsConstants.TutorialDictKeys.WIKI_MESSAGES]:
        var message_node := __get_text_label(message)
        %VBoxContainer.add_child(message_node)
        message_node.owner = get_tree().edited_scene_root

func __get_title_label(text: String) -> StripBackgroundLabel:
    var node := strip_background_label.instantiate() as StripBackgroundLabel
    node.text = text
    node.font_size = 60
    node.line_space = 6
    node.background_color = StripBackgroundLabel.StripColors.DARK
    node.alllow_auto_custom_minimum_size = false
    node.auto_wrap = true
    node.h_padding_with_autowrap = 2 * 12
    node.v_padding_with_autowrap = 2 * 12

    return node

func __get_text_label(text: String) -> StripBackgroundLabel:
    var node := strip_background_label.instantiate() as StripBackgroundLabel
    node.text = text
    node.font_size = 48
    node.line_space = 3
    node.background_color = StripBackgroundLabel.StripColors.LIGHT
    node.alllow_auto_custom_minimum_size = false
    node.auto_wrap = true
    node.h_padding_with_autowrap = 2 * 24
    node.v_padding_with_autowrap = 2 * 24

    return node


func _on_configuration_updated() -> void:
    if not trigger_update_tutorials_list:
        return

    for child in %VBoxContainer.get_children():
        if child is StripBackgroundLabel:
            %VBoxContainer.remove_child(child)
            child.queue_free()
    
    add_all_tutorials()

func _on_back_pressed() -> void:
    GlobalAudio.play_back_click()
    var new_screen = GlobalPreloaded.screens[Paths.MAIN_MENU_SCENE_PATH].instantiate()
    requested_change_screen.emit(new_screen)

func _notification(what: int) -> void:
    match what:
        NOTIFICATION_WM_GO_BACK_REQUEST:
            _on_back_pressed.call_deferred()