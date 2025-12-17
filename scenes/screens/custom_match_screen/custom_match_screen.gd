class_name CustomMatchScreen extends Screen

var selected_mode: GameplayConstants.Modes = GameplayConstants.Modes.INFINITE

func _ready() -> void:
    assert([GameplayConstants.Modes.CLASSIC, GameplayConstants.Modes.INFINITE].has(selected_mode), 'Invalid `game_mode`. Only INFINITE and CLASSIC are allowed on custom match screen.')
    _load_last_configuration()

func _load_last_configuration() -> void:
    var save_file = FileAccess.open_encrypted(
            Paths.CUSTOM_MATCH_SAVE_DATA,
            FileAccess.READ, 
            Constants.PASS_FOR_ENCRYPTED_SAVE_DATA
        )

    if save_file != null:
        var saved_array = save_file.get_var(true)

        if saved_array[0] == GameplayConstants.Modes.INFINITE:
            %InfinitButton.button_pressed = true
        elif saved_array[0] == GameplayConstants.Modes.CLASSIC:
            %ClassicButton.button_pressed = true
            
        %NumberOfCards.value_selected = saved_array[1]
        %Minutes.value_selected = saved_array[2]
        %MaxMoves.value_selected = saved_array[3]
    else:
        var open_file_error = FileAccess.get_open_error()
        if open_file_error != ERR_FILE_NOT_FOUND:
            print_stack()
            printerr('Error trying to load data %d' % open_file_error)

func _save_configuration() -> void:
    var save_file = FileAccess.open_encrypted(
            Paths.CUSTOM_MATCH_SAVE_DATA, 
            FileAccess.WRITE, 
            Constants.PASS_FOR_ENCRYPTED_SAVE_DATA
        )

    var saved_array = [
        selected_mode,
        %NumberOfCards.get_selected_value(),
        %Minutes.get_selected_value(),
        %MaxMoves.get_selected_value(),
    ]

    if save_file != null:
        save_file.resize(0)
        save_file.store_var(saved_array)
    else:
        print_stack()
        printerr('Error trying to save data %d' % FileAccess.get_open_error())

func _on_infinit_button_toggled(_toggled_on:bool) -> void:
    GlobalAudio.play_toggle_click(false)
    selected_mode = GameplayConstants.Modes.INFINITE

    %ClassicButton.modulate = Color(1,1,1,0.8)
    %InfinitButton.modulate = Color(1,1,1,1)
    
    %NumberOfCards.step = 1
    %NumberOfCards.min_value = 9

func _on_classic_button_toggled(_toggled_on:bool) -> void:
    GlobalAudio.play_toggle_click(false)
    selected_mode = GameplayConstants.Modes.CLASSIC

    %InfinitButton.modulate = Color(1,1,1,0.8)
    %ClassicButton.modulate = Color(1,1,1,1)

    %NumberOfCards.step = 2
    %NumberOfCards.min_value = 10

    if %NumberOfCards.value_selected % 2 != 0:
        %NumberOfCards.value_selected = max(%NumberOfCards.value_selected - 1, %NumberOfCards.min_value)

func _on_back_pressed() -> void:
    GlobalAudio.play_back_click()
    var new_screen = GlobalPreloaded.screens[Paths.MAIN_MENU_SCENE_PATH].instantiate()
    requested_change_screen.emit(new_screen)

func _on_play_pressed() -> void:
    GlobalAudio.play_normal_click()
    var new_screen := GameplayScreen.get_gameplay(
        selected_mode,
        %NumberOfCards.get_selected_value(),
        %Minutes.get_selected_value() * 60,
        %MaxMoves.get_selected_value(),
    )

    _save_configuration()
    requested_change_screen.emit(new_screen)

func _notification(what: int) -> void:
    match what:
        NOTIFICATION_WM_GO_BACK_REQUEST:
            _on_back_pressed.call_deferred()