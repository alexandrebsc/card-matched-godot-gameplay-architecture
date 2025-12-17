class_name MainMenuScreen extends Screen

func _ready():
    adjust_visible_buttons_per_plataform()

func adjust_visible_buttons_per_plataform() -> void:
    if (
        Constants.ANDROID_PLATAFORMS.has(OS.get_name()) or 
        Constants.IOS_PLATAFORMS.has(OS.get_name())
    ):
        %Follow.visible = true
        %Donate.visible = false
    else: # For any other case, consider it is a PC
        %Follow.visible = false
        %Donate.visible = true

func _on_custom_match_pressed() -> void:
    GlobalAudio.play_normal_click()
    __request_change_to_scene_by_path(Paths.CUSTOM_MATCH_SCENE_PATH)

func _on_challenges_pressed() -> void:
    GlobalAudio.play_normal_click()
    __request_change_to_scene_by_path(Paths.CHALLENGES_LEVEL_SELECTION_SCENE_PATH)

func _on_wiki_pressed() -> void:
    GlobalAudio.play_normal_click()
    __request_change_to_scene_by_path(Paths.WIKI_SCENE_PATH)

func _on_settings_pressed() -> void:
    GlobalAudio.play_normal_click()
    __request_change_to_scene_by_path(Paths.SETTINGS_SCENE_PATH)

func _on_donate_pressed() -> void:
    GlobalAudio.play_normal_click()
    __request_change_to_scene_by_path(Paths.DONATIONS_SCENE_PATH)

func _on_follow_pressed() -> void:
    GlobalAudio.play_normal_click()
    %FollowButtonsPopUp.visible = true

func __request_change_to_scene_by_path(scene_path: String) -> void:
    var new_screen = GlobalPreloaded.screens[scene_path].instantiate()
    requested_change_screen.emit(new_screen)

func _on_share_pressed() -> void:
    GlobalAudio.play_normal_click()
    %ShareButtonsPopUp.visible = true

func _notification(what: int) -> void:
    match what:
        NOTIFICATION_WM_GO_BACK_REQUEST:
            get_tree().root.propagate_notification(NOTIFICATION_WM_CLOSE_REQUEST)
            get_tree().quit()

func _on_rate_pressed() -> void:
    GlobalAudio.play_normal_click()
    if Constants.ANDROID_PLATAFORMS.has(OS.get_name()):
        OS.shell_open(Constants.GOOGLE_PLAY_REVIEW_URL)
    elif Constants.IOS_PLATAFORMS.has(OS.get_name()):
        OS.shell_open(Constants.IOS_APP_STORE_REVIEW_URL)
    else: # For any other case, consider it is a PC
        OS.shell_open(Constants.STEAM_REVIEW_URL)