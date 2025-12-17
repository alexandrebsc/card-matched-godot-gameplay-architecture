@tool

class_name PointsScreen extends Screen

signal configuration_updated

@export var card_sprite_scene: PackedScene
@export var game_mode: GameplayConstants.Modes = GameplayConstants.Modes.INFINITE:
    set(value):
        game_mode = value
        configuration_updated.emit()

@export var base_score: int
@export var moves_made: int
@export var time_used_in_seconds: int
@export var frames_of_all_matched_cards: PackedInt32Array
@export var gameplay_configuration: Dictionary

var __set_score_value_last_called_value: int = 0
var __play_tick_last_called_value: int = 0

var total_score: int = 0
var time_bonus: int = 0
var cards_bonus: int = 0
var moves_bonus: int = 0

var highest_score: int

var tween: Tween

func _ready() -> void:
    if Engine.is_editor_hint():
        return

    _calculate_score_bonus()
    _load_and_save_highest_score()
    _set_highest_score_value(highest_score)
    _prepare_matched_cards()
    _animate()
    await tween.finished

func _process(_delta: float) -> void:
    if Engine.is_editor_hint():
        return

func _input(event):
    if (
            event is InputEventMouseButton 
            or event is InputEventScreenTouch
    ):
        if tween.is_running():
            _animate(true)

func _prepare_matched_cards() -> void:
    _add_matched_cards_to_grid()
    _adjust_matched_cards_grid()
    
    get_tree().get_root().size_changed.connect(_adjust_matched_cards_grid)

func _add_matched_cards_to_grid() -> void:
    for frame in frames_of_all_matched_cards:
        var sprite := card_sprite_scene.instantiate() as CardSprite
        sprite.sprite_frame = frame
        %FlowContainer.add_child(sprite)

func _adjust_matched_cards_grid() -> void:
    const MAX_X_SEPARATION = 48.0
    const MIN_X_SEPARATION = 8.0
    const Y_SEPARATION = 68.0
    const X_TOTAL_PADDING = 64.0
    const Y_SIZE_USED_BY_MATCHED_CARDS_ON_1280_SCREEN = 298
    
    var number_of_columns: int
    var number_of_rows: int
    var number_of_cards: int = frames_of_all_matched_cards.size()
    var best_scale: float = 1.0

    var allocated_y_space := 1280 - Y_SIZE_USED_BY_MATCHED_CARDS_ON_1280_SCREEN
    var all_space = get_viewport().get_visible_rect().size
    var available_size = Vector2(all_space[0], all_space[1] - allocated_y_space)

    # Get best scale
    while true:
        var new_available_size = available_size - Vector2(X_TOTAL_PADDING * best_scale, 0)
        number_of_columns = floor(new_available_size[0] / (MAX_X_SEPARATION * best_scale))
        number_of_rows = floor(new_available_size[1] / (Y_SEPARATION * best_scale))

        if (number_of_rows * number_of_columns) > number_of_cards:
            best_scale += 0.1
        else:
            if best_scale > 1.0:
                best_scale -= 0.1
            
            available_size = available_size - Vector2(X_TOTAL_PADDING * best_scale, 0)
            number_of_columns = floor(available_size[0] / (MAX_X_SEPARATION * best_scale))
            number_of_rows = floor(available_size[1] / (Y_SEPARATION * best_scale))
            
            break

    # Set cards to best scale
    for child: CardSprite in %FlowContainer.get_children():
        child.linear_scale = best_scale

    # Apply best scale and separations on grid
    if best_scale > 1:
        %FlowContainer.add_theme_constant_override('h_separation', MAX_X_SEPARATION * best_scale)
        %FlowContainer.add_theme_constant_override('v_separation', Y_SEPARATION * best_scale)
    else:
        %FlowContainer.add_theme_constant_override('v_separation', Y_SEPARATION)
        %FlowContainer.add_theme_constant_override('h_separation', MAX_X_SEPARATION)

        while true:
            var childs_in_a_row = ceil(number_of_cards/(number_of_rows * 1.0))
            if number_of_columns < childs_in_a_row:
                var h_separation = min(floor(available_size[0] / childs_in_a_row), MAX_X_SEPARATION)
                %FlowContainer.add_theme_constant_override('h_separation', h_separation)
                number_of_columns = floor(available_size[0] / h_separation)

                if h_separation <= MIN_X_SEPARATION:
                    var exceed_sprite_scene = %FlowContainer.get_child(0)
                    %FlowContainer.remove_child(exceed_sprite_scene)
                else:
                    break
            else:
                break

    # Center cards on grid
    %MatchedCardsMarginContainer.add_theme_constant_override(&'margin_right', ceil(64*best_scale))
    %MatchedCardsMarginContainer.add_theme_constant_override(&'margin_bottom', ceil(64*best_scale))

func _calculate_score_bonus() -> void:
    if base_score == 0:
        return
    
    time_bonus = floor(base_score/ (time_used_in_seconds/60.0))
    moves_bonus = floor(base_score/ ((moves_made+1)/10.0))

    var number_of_board_cards = gameplay_configuration['board_number_of_cards']
    var bonus_per_card: float = 1 + ((number_of_board_cards - 9)/10.0)
    cards_bonus = floor(frames_of_all_matched_cards.size() * bonus_per_card)
    total_score = base_score + time_bonus + cards_bonus + moves_bonus

func _load_and_save_highest_score() -> void:
    var save_file = FileAccess.open_encrypted(
            Paths.POINTS_SCREEN_SAVE_DATA, 
            FileAccess.READ, 
            Constants.PASS_FOR_ENCRYPTED_SAVE_DATA
        )

    var current_gameplay_id = "%d%d" % [
            gameplay_configuration['game_mode'], 
            (gameplay_configuration['challenge_config_dict']['challenge_level'] + 1)
            if gameplay_configuration['is_challenge_gameplay'] else 0
    ]

    highest_score = 0
    var saved_dict := {}

    if save_file != null:
        saved_dict = save_file.get_var(true)
        if saved_dict.has(current_gameplay_id):
            highest_score = saved_dict[current_gameplay_id]
    else:
        var open_file_error = FileAccess.get_open_error()
        if open_file_error != ERR_FILE_NOT_FOUND:
            print_stack()
            printerr('Error trying to load data %d' % open_file_error)

    if total_score > highest_score:
        saved_dict[current_gameplay_id] = total_score
        
        save_file = FileAccess.open_encrypted(
                Paths.POINTS_SCREEN_SAVE_DATA, 
                FileAccess.WRITE, 
                Constants.PASS_FOR_ENCRYPTED_SAVE_DATA
            )
        save_file.resize(0)
        
        if save_file != null:
            save_file.store_var(saved_dict)
        else:
            print_stack()
            printerr('Error trying to save data %d' % FileAccess.get_open_error())

func _update_score_text_based_on_game_type() -> void:
    print('Setting up points screen for %d' % game_mode)
    match game_mode: 
        GameplayConstants.Modes.INFINITE:
            %ModeLabelMarginContainer.add_theme_constant_override(&'margin_left', 400)
            %ScoreModeLabel.text = 'Infinite'
            %PlayAgain.visible = true
        GameplayConstants.Modes.CLASSIC:
            %ModeLabelMarginContainer.add_theme_constant_override(&'margin_left', 400)
            %ScoreModeLabel.text = 'Classic'
            %PlayAgain.visible = true
        _: # Is challenge
            %ModeLabelMarginContainer.add_theme_constant_override(&'margin_left', 450)
            %ScoreModeLabel.text = 'Challenge'
            if gameplay_configuration['challenge_config_dict']['win']:
                %PlayAgain.visible = false
                %Next.visible = true
            else:
                %PlayAgain.visible = true
                %Next.visible = false

func _animate(no_delay = false):
    var last_score: int = 0
    
    if tween != null:
        tween.kill()

    tween = create_tween()
    tween.set_parallel(true)

    var INITIAL_DURATION = 0.0 if no_delay else 3.0
    var VALUES_DURATION = 0.0 if no_delay else 0.5
    var BONUS_DURATION = 0.0 if no_delay else 1.0
    var BONUS_DELAY = 0.0 if no_delay else 0.5

    if base_score > 0:
        tween.chain().tween_method(_set_score_value, last_score, last_score + base_score, INITIAL_DURATION).set_trans(tween.TRANS_QUART).set_ease(tween.EASE_OUT)

        tween.tween_method(_set_time_value, 0, time_used_in_seconds, VALUES_DURATION).set_trans(tween.TRANS_LINEAR).set_delay(INITIAL_DURATION)
        tween.tween_method(_set_number_of_moves, 0, moves_made, VALUES_DURATION).set_trans(tween.TRANS_LINEAR).set_delay(INITIAL_DURATION)
        tween.tween_method(_set_number_of_cards, 0, frames_of_all_matched_cards.size(), VALUES_DURATION).set_trans(tween.TRANS_LINEAR).set_delay(INITIAL_DURATION)

        last_score += base_score

        tween.chain().tween_method(_set_time_bonus, 0, time_bonus, BONUS_DURATION).set_delay(BONUS_DELAY)
        tween.chain().tween_method(_set_score_value, last_score, last_score + time_bonus, BONUS_DURATION)
        last_score += time_bonus
        
        tween.chain().tween_method(_set_moves_bonus, 0, moves_bonus, BONUS_DURATION).set_delay(BONUS_DELAY)
        tween.chain().tween_method(_set_score_value, last_score, last_score + moves_bonus, BONUS_DURATION)
        last_score += moves_bonus
        
        tween.chain().tween_method(_set_cards_bonus, 0, cards_bonus, BONUS_DURATION).set_delay(BONUS_DELAY)
        tween.chain().tween_method(_set_score_value, last_score, last_score + cards_bonus, BONUS_DURATION)
        last_score += cards_bonus

    if last_score > highest_score:
        tween.chain().tween_property(%HighestScoreValue, 'text', 'New highest', 0)
        tween.chain().tween_callback(_blink_score_and_highest)
        tween.chain().tween_callback(GlobalAudio.play_sound_effect.bind(%NewHighestAudio)).set_delay(0.5)
    else:
        tween.chain().tween_callback(%AnimationPlayer.play.bind(&'blink_score'))

func _blink_score_and_highest() -> void:
    %AnimationPlayer.play(&'blink_score')
    %AnimationPlayer2.play(&'blink_highest_score')

func _set_highest_score_value(value: int):
    %HighestScoreValue.text = 'Highest: %d' % value

func _set_score_value(value: int):
    if __set_score_value_last_called_value != value:
        GlobalAudio.play_sound_effect(%PointIncreaseAudio)
    __set_score_value_last_called_value = value

    %ScoreValue.text = '%d' % value

func _set_time_value(value: int):
    var seconds: float = fmod(value, 60.0)
    var minutes: int = int(value / 60.0) % 60
    
    __play_tick(int(seconds))
    %TimeValue.text = "%02d:%02d" % [minutes, seconds]

func _set_number_of_moves(value: int):
    __play_tick(value)
    %MovesValue.text = '%d' % value

func _set_number_of_cards(value: int):
    __play_tick(value)
    %CardsValue.text = '%d' % value

func _set_time_bonus(value: int):
    __play_tick(value)
    __set_bonus_value(%TimeBonus, value)

func _set_moves_bonus(value: int):
    __play_tick(value)
    __set_bonus_value(%MovesBonus, value)

func _set_cards_bonus(value: int):
    __play_tick(value)
    __set_bonus_value(%CardsBonus, value)

func __play_tick(value: int) -> void:
    if __play_tick_last_called_value != value:
        GlobalAudio.play_sound_effect(%PointTickAudio)
    __play_tick_last_called_value = value

func __set_bonus_value(node: StripBackgroundLabel, value: int):
    if value == 0:
        node.text = '-'
    if value > 0:
        node.text = '+%d' % value
    if value < 0:
        node.text = '-%d' % value

func _on_configuration_updated() -> void:
    _update_score_text_based_on_game_type()

func _on_play_again_pressed() -> void:
    GlobalAudio.play_normal_click()
    var new_screen := GameplayScreen.get_gameplay_using_configuration_dict(gameplay_configuration)
    requested_change_screen.emit(new_screen)

func _on_exit_pressed() -> void:
    GlobalAudio.start_music()
    GlobalAudio.play_back_click()
    var new_screen
    if gameplay_configuration['is_challenge_gameplay']:
        new_screen = GlobalPreloaded.screens[Paths.CHALLENGE_GAMEPLAY_SELECTION_SCENE_PATH].instantiate()
        new_screen.challenge_level = gameplay_configuration['challenge_config_dict']['challenge_level']
    else:
        new_screen = GlobalPreloaded.screens[Paths.CUSTOM_MATCH_SCENE_PATH].instantiate()
    
    requested_change_screen.emit(new_screen)

func _on_next_pressed() -> void:
    GlobalAudio.play_normal_click()
    var challenge_id: int = ChallengesSaveData.get_challenge_id(
            gameplay_configuration['challenge_config_dict']['challenge_level'],
            game_mode,
    )

    var next := ChallengesSaveData.get_next_challenge_level_and_gameplay_type(challenge_id)
    var new_screen := ChallengeGameplaySelectionScreen.get_challenge_gameplay_screen(
            next[0],
            next[1]
    )

    requested_change_screen.emit(new_screen)

func _notification(what: int) -> void:
    match what:
        NOTIFICATION_WM_GO_BACK_REQUEST:
            _on_exit_pressed.call_deferred()