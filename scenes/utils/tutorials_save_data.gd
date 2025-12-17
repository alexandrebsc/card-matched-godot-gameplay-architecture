class_name TutorialsSaveData extends RefCounted

const pop_up_scene = preload(Paths.TUTORIAL_POP_UP_SCENE_PATH)

## Tutorials are stored in a PackedVector2Array.
## The first index is a TutorialsConstants.TutorialTypes. 
## And the second index is: GameplayConstants.Modes, CardsConstants.CardSpriteFrame or PointsCalculator.Combos 
static var __already_displayed_tutorials: PackedVector2Array
static var pending_display_tutorial: PackedVector2Array


static func add_to_pending_card_tutorials(tutorial_id: int) -> void:
    if TutorialsConstants.CardsWithTutorial.has(tutorial_id):
        __add_to_pending_tutorials(TutorialsConstants.TutorialTypes.CARDS, tutorial_id)

static func add_to_pending_game_tutorials(tutorial_id: int) -> void:
    __add_to_pending_tutorials(TutorialsConstants.TutorialTypes.GAME_MODE, tutorial_id)

static func add_to_pending_combo_tutorials(tutorial_id: int) -> void:
    __add_to_pending_tutorials(TutorialsConstants.TutorialTypes.COMBO, tutorial_id)

static func __add_to_pending_tutorials(tutorial_type: TutorialsConstants.TutorialTypes, tutorial_id: int) -> void:
    if (
            __has_tutorial_been_displayed(tutorial_type, tutorial_id)
            or not SettingsScreen.is_tutorials_enabled
        ):
        return
    
    pending_display_tutorial.append(Vector2(tutorial_type, tutorial_id))

static func get_pending_pop_ups_nodes_tutorials() -> Array:
    if pending_display_tutorial.size() <= 0:
        return Array()
    
    var tutorials_to_display = Array()
    
    for tutorial_vector in pending_display_tutorial:
        tutorials_to_display.append(
                _get_pop_up(int(tutorial_vector[0]), int(tutorial_vector[1]))
        )

    __already_displayed_tutorials.append_array(pending_display_tutorial)
    __save_tutorials_data()
    pending_display_tutorial.clear()

    return tutorials_to_display

static func _get_pop_up(tutorial_type: TutorialsConstants.TutorialTypes, tutorial_id: int) -> PopUp:
    var pop_up := pop_up_scene.instantiate()

    var tutorial = TutorialsConstants.MAP_TUTORIALS_BY_TYPE[tutorial_type][tutorial_id]

    pop_up.title = tutorial[TutorialsConstants.TutorialDictKeys.POP_UP_TITLE]
    pop_up.messages = tutorial[TutorialsConstants.TutorialDictKeys.POP_UP_MESSAGES]
    pop_up.mode = PopUp.PopUpMode.OK

    return pop_up

static func reset_displayed_tutorials() -> void:
    __already_displayed_tutorials = Array()
    __save_tutorials_data()

static func __has_tutorial_been_displayed(tutorial_type: TutorialsConstants.TutorialTypes, tutorial_id: int) -> bool:
    return __already_displayed_tutorials.has(Vector2(tutorial_type, tutorial_id))


static func __save_tutorials_data() -> void:
    var save_file = FileAccess.open_encrypted(
            Paths.TUTORIALS_SAVE_DATA,
            FileAccess.WRITE, 
            Constants.PASS_FOR_ENCRYPTED_SAVE_DATA
        )

    if save_file != null:
        save_file.resize(0)
        save_file.store_var(__already_displayed_tutorials)
    else:
        print_stack()
        printerr('Error trying to save data %d' % FileAccess.get_open_error())


static func load_tutorials_saved_data():
    var save_file = FileAccess.open_encrypted(
            Paths.TUTORIALS_SAVE_DATA,
            FileAccess.READ, 
            Constants.PASS_FOR_ENCRYPTED_SAVE_DATA
        )

    if save_file != null:
        __already_displayed_tutorials = save_file.get_var(true)
    else:
        var open_file_error = FileAccess.get_open_error()
        if open_file_error != ERR_FILE_NOT_FOUND:
            print_stack()
            printerr('Error trying to load data %d' % open_file_error)
        
        __already_displayed_tutorials = Array()