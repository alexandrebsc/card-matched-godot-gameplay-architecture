class_name SettingsScreen extends Screen

static var is_music_enabled: bool:
    set(value):
        is_music_enabled = value
        if value:
            GlobalAudio.start_music()
        else: 
            GlobalAudio.stop_music(true)
static var is_sound_enabled: bool
static var is_tutorials_enabled: bool

static var last_loaded_settings = null

func _ready() -> void:
    # NOTE: Intecionally force disable music feature
    %ToggleMusic.visible = false

    %ToggleTutorials.button_pressed = not is_tutorials_enabled
    %ToggleMusic.button_pressed = not is_music_enabled
    %ToggleSounds.button_pressed = not is_sound_enabled

static func load_settings() -> void:
    if last_loaded_settings != null and last_loaded_settings == get_save_data_array():
        return

    var save_file = FileAccess.open_encrypted(
            Paths.SETTINGS_SAVE_DATA,
            FileAccess.READ, 
            Constants.PASS_FOR_ENCRYPTED_SAVE_DATA
        )

    if save_file != null:
        is_music_enabled = save_file.get_var()
        is_sound_enabled = save_file.get_var()
        is_tutorials_enabled = save_file.get_var()
        last_loaded_settings = get_save_data_array()
    else:
        var open_file_error = FileAccess.get_open_error()
        if open_file_error != ERR_FILE_NOT_FOUND:
            print_stack()
            printerr('Error trying to load data %d' % open_file_error)
        is_music_enabled = true
        is_sound_enabled = true
        is_tutorials_enabled = true

static func save_settings() -> void:
    var save_file = FileAccess.open_encrypted(
            Paths.SETTINGS_SAVE_DATA,
            FileAccess.WRITE, 
            Constants.PASS_FOR_ENCRYPTED_SAVE_DATA
        )

    if save_file != null:
        save_file.resize(0)
        save_file.store_var(is_music_enabled)
        save_file.store_var(is_sound_enabled)
        save_file.store_var(is_tutorials_enabled)
        last_loaded_settings = get_save_data_array()
    else:
        print_stack()
        printerr('Error trying to save data %d' % FileAccess.get_open_error())

static func get_save_data_array() -> Array:
    return [is_music_enabled, is_sound_enabled, is_tutorials_enabled]

func _on_toggle_tutorials_toggled(toggled_on:bool) -> void:
    GlobalAudio.play_toggle_click(toggled_on)
    is_tutorials_enabled = not toggled_on

func _on_toggle_sounds_toggled(toggled_on:bool) -> void:
    GlobalAudio.play_toggle_click(toggled_on)
    is_sound_enabled = not toggled_on

func _on_toggle_music_toggled(toggled_on:bool) -> void:
    GlobalAudio.play_toggle_click(toggled_on)
    is_music_enabled = not toggled_on

func _on_reset_tutorials_pressed() -> void:
    GlobalAudio.play_normal_click()
    %ResetTutorialsPopUp.visible = true

func _on_reset_tutorials_pop_up_yes() -> void:
    %ResetTutorialsPopUp.visible = false
    TutorialsSaveData.reset_displayed_tutorials()

func _on_reset_tutorials_pop_up_no() -> void:
    %ResetTutorialsPopUp.visible = false

func _on_back_button_pressed() -> void:
    GlobalAudio.play_back_click()
    save_settings()
    var new_screen = GlobalPreloaded.screens[Paths.MAIN_MENU_SCENE_PATH].instantiate()
    requested_change_screen.emit(new_screen)

func _notification(what: int) -> void:
    match what:
        NOTIFICATION_WM_GO_BACK_REQUEST:
            _on_back_button_pressed.call_deferred()