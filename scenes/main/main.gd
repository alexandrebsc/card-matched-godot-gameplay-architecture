class_name Main extends Node

var current_screen_scene: Screen

func _ready() -> void:
    Paths.init_save_dir()
    SettingsScreen.load_settings()
    TutorialsSaveData.load_tutorials_saved_data()
    current_screen_scene = GlobalPreloaded.screens[Paths.MAIN_MENU_SCENE_PATH].instantiate()
    __connect_request_change_screen_signal()
    add_child(current_screen_scene)

func _on_requested_change_screen(new_screen):
    current_screen_scene.queue_free()
    add_child(new_screen)
    
    current_screen_scene = new_screen
    __connect_request_change_screen_signal()
    
func __connect_request_change_screen_signal() -> void:
    current_screen_scene.requested_change_screen.connect(_on_requested_change_screen)

