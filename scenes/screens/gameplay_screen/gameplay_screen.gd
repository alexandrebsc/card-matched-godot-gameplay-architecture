class_name GameplayScreen extends Screen

signal pause
signal resume

const LOSE_STREAM = preload(Paths.LOSE_AUDIO_PATH)
const WIN_STREAM = preload(Paths.WIN_AUDIO_PATH)

@export var card_scene: PackedScene

@export var board_number_of_cards: int = 12
@export var game_duration_in_seconds: float = 120
@export var time_for_flipped_cards_to_turn_down_by_itself: float = 1
@export var max_moves: int = 999
@export var challenge_config_dict: Dictionary
@export var score_goal: int = -1

static var DEBUG = true
static var allow_player_inputs: bool = false

var callable_queue: CallableQueue = CallableQueue.new()

## Child must set this value
var game_mode: GameplayConstants.Modes
## If challenge child must set this value `true` to enable the challenge behavior. NOTE: When `true` must implement `_virtual_is_challenge_completed()`, implement `_virtual_init_challenge_config()` and set `challenge_level` to work proprely.
var is_challenge_gameplay: bool = false
## If is_challenge_gameplay is `true`, must be set
var challenge_level: ChallengeConstants.ChallengeLevel

var flipped_cards: Array[Card]
var just_add_cards: Array[Card]

var pending_process_flipped_cards: Array
var flipping_card_down: bool

var card_pair_generator: RandomCardsPairsGenerator
var cards_processor: CardsProcessor

var is_game_ended: bool = false

@onready var score: int = 0:
    set(value):
        if score_goal > 0:
            score = value
            var score_goal_progress = score_goal - score
            score_goal_progress = max(0, score_goal_progress)
            %UpperGUI.set_score(score_goal_progress)
            if score_goal_progress <= 0:
                _safe_async_game_ended()
        else:
            score = max(0, value)
            %UpperGUI.set_score(score)
@onready var paused: bool = false
@onready var board: Board = %Board
@onready var lower_gui: LowerGUI = %LowerGUI
@onready var animations: GameplayCardsAnimations = %GameplayCardsAnimations

func _ready() -> void:
    allow_player_inputs = false
    GlobalAudio.stop_music()
    add_child(callable_queue)

    if is_challenge_gameplay:
        assert(challenge_level != null, '`challenge_level` must be set when `is_challenge_gameplay` is true')
        assert(challenge_config_dict != null, '`challenge_config_dict` must be set when `is_challenge_gameplay` is true')

    if card_pair_generator == null:
        print('`card_pair_generator` initialized by GameplayScreen')
        card_pair_generator = RandomCardsPairsGenerator.new(board_number_of_cards)

    if cards_processor == null:
        print('`cards_processor` initialized by GameplayScreen')
        cards_processor = CardsProcessor.new(%GameplayCardsAnimations)
    
    %LowerButtons.visible = false
    board.number_of_cards = board_number_of_cards

    await _async_add_cards_to_free_board_spaces()
    %LowerGUI.max_moves = max_moves
    %UpperGUI.setup_timer(game_duration_in_seconds)
    
    if score_goal > 0:
        %UpperGUI.score_as_goal = true
        %UpperGUI.set_score(score_goal, false)
    

    if is_challenge_gameplay:
        var tween = create_tween()
        %CountDownText.visible = false
        %ChallengeTitleUpper.text = ChallengeConstants.MAP_CHALLENGES_TITLE[challenge_level]
        %ChallengeTitleLower.text = GameplayConstants.MAP_GAMEPLAY_TITLES[game_mode]
        tween.tween_property(%ChallengeTitle, 'visible', true, 0)
        tween.tween_property(%ChallengeTitle, 'modulate', Color(0,0,0,0), 1.5).set_delay(1).set_trans(tween.TRANS_QUINT)
        tween.tween_property(%ChallengeTitle, 'visible', false, 0)
        await tween.finished

    TutorialsSaveData.add_to_pending_game_tutorials(game_mode)
    await _async_display_pending_tutorial_pop_ups()
    allow_player_inputs = false
    
    GlobalAudio.play_sound_effect(%CountDownAudioPlayer)
    %CountDownAnimation.play(&'count_down')
    await %CountDownAnimation.animation_finished
    
    %UpperGUI.start_timer()
    allow_player_inputs = true

func _async_replace_not_flipped_card(card: Card) -> void:
    board.remove_card(card)
    if not card.has_been_a_random_face:
        card_pair_generator.add_to_possible_faces(card.face)
    _add_card_to_board(card.index)
    board.update_cards_positions()
    await _async_wait_just_add_cards()
    card.queue_free()

## Function used for DEBUG 
func _async_init_preset_board(animated: bool = false) -> void:
    var index: int = 0
    
    for i in [54, 54, 0, 0, 1, 1, 60, 60, 2, 2, 3, 3]:
        var card := card_scene.instantiate() as Card
    
        card.init(i, index, animated)
        __connect_card_signals(card)
        
        board.async_add_card(card)
        just_add_cards.append(card)
        index += 1

    board.update_cards_positions()
    await _async_wait_just_add_cards()

func _async_add_cards_to_free_board_spaces(animated: bool = false) -> void:
    for i in board.free_spaces_indexes:
        _add_card_to_board(i, animated)
    
    board.update_cards_positions()
    await _async_wait_just_add_cards()

## After using, must call await _async_wait_just_add_cards() to wait for cards animations
func _add_card_to_board(index: int, animated: bool = false) -> void:
    var card := card_scene.instantiate() as Card
    
    card.init(card_pair_generator.get_next(), index, animated)
    __connect_card_signals(card)
    
    board.async_add_card(card)
    just_add_cards.append(card)

func _async_wait_just_add_cards() -> void:
    for card in just_add_cards:
        await card._async_wait_animation()
    just_add_cards.clear()

func __connect_card_signals(card: Card) -> void: 
    card.player_flipped_card.connect(_on_card_flipped)
    pause.connect(card._on_pause)
    resume.connect(card._on_resume)

func __process_pending_flipped_cards() -> void:
    while pending_process_flipped_cards.size() > 0:
        var flipped_card =  pending_process_flipped_cards.pop_front()
        if flipped_card != null:
            @warning_ignore('redundant_await')
            # NOTE: childs implementetions do have await
            _safe_async_process_flipped_card(flipped_card)

func _safe_async_process_flipped_card(flipped_card: Card) -> void:
    callable_queue.add_queue(
                    _async_process_flipped_card.bind(flipped_card)
            )

func _async_process_flipped_card(flipped_card: Card) -> void:
    flipped_cards.append(flipped_card)
    
    @warning_ignore('redundant_await')
    # NOTE: childs implementetions do have await
    await cards_processor.async_check_card(flipped_card, flipped_cards[-2] if flipped_cards.size() > 1 else null)
    await _async_display_pending_tutorial_pop_ups(1.5)

    if flipped_cards.size() > 0 and flipped_cards.size() % 2 == 0:
        await cards_processor.async_check_match(flipped_cards[-2], flipped_cards[-1])

func _async_timed_turn_flipped_cards_down(wait: bool = true) -> void:
    flipping_card_down = true
    
    if wait:
        var timer := ForcibleTimer.new()
        %FlippedCardsTimers.add_child(timer)
        timer.start(time_for_flipped_cards_to_turn_down_by_itself)
        await timer.timeout
    
    await _async_force_flipped_cards_down()
    __process_pending_flipped_cards()
    flipping_card_down = false

func _async_force_flipped_cards_down() -> void:
    for card in flipped_cards:
        card.turn_face_dn()
    flipped_cards.clear()
    %LowerGUI.decrease_moves_by_one()
    await cards_processor.async_clear_matched_cards()

func _pause_game() -> void:
    paused = true
    __pause_flipped_timers()
    allow_player_inputs = false
    pause.emit()

func _resume_game() -> void:
    paused = false
    resume.emit()
    __resume_flipped_timers()
    allow_player_inputs = true

func __pause_flipped_timers() -> void:
    for timer: ForcibleTimer in %FlippedCardsTimers.get_children():
        timer.paused = true

func __resume_flipped_timers() -> void:
    for timer: ForcibleTimer in %FlippedCardsTimers.get_children():
        timer.paused = false

func _safe_async_display_pending_tutorial_pop_ups() -> void:
    callable_queue.add_queue(_async_display_pending_tutorial_pop_ups)

func _async_display_pending_tutorial_pop_ups(wait: float = 0) -> void:
    var pop_ups: Array = TutorialsSaveData.get_pending_pop_ups_nodes_tutorials()
    
    if pop_ups.size() <= 0:
        return

    _pause_game()

    pop_ups[0].wait = wait
    for pop_up in pop_ups:
        add_child(pop_up)
        await pop_up.ok
        pop_up.queue_free()
    
    _resume_game()

func _safe_async_game_ended(animated = true) -> void:
    if not is_game_ended:
        is_game_ended = true
        callable_queue.add_queue(_async_game_ended.bind(animated))

func _async_game_ended(animated = true) -> void:
    print('_async_game_ended started')
    _pause_game()
    
    __update_current_challenge_id()

    if animated:
        await get_tree().create_timer(time_for_flipped_cards_to_turn_down_by_itself).timeout
        await _async_animate_game_end()

    if is_challenge_gameplay:
        challenge_config_dict['win'] = _virtual_is_challenge_completed()

    _change_to_points_screen()
    
    print('_async_game_ended ended')

func _safe_async_game_end_process_cards(animated: bool = true) -> void:
    if not is_game_ended:
        is_game_ended = true
        callable_queue.add_queue(_async_game_end_process_cards.bind(animated))

func _async_game_end_process_cards(animated: bool = true) -> void:
    allow_player_inputs = false
    await _async_timed_turn_flipped_cards_down()
    await _async_game_ended(animated)

func _async_animate_game_end() -> void:
    print('_async_animate_game_end started')
    %CountDownAnimation.play(&'RESET')
    await %CountDownAnimation.animation_finished

    var tween = create_tween()
    
    var text := 'Game End'
    if is_challenge_gameplay:
        if _virtual_is_challenge_completed():
            text = 'Completed'
            GlobalAudio.play_sound_effect(%CompletedAudio, WIN_STREAM)
        else:
            text = 'Failed'
            GlobalAudio.play_sound_effect(%CompletedAudio, LOSE_STREAM)

    %StripExpand.visible = true
    tween.tween_property(%CountDownText, 'text', text, 0)
    tween.tween_property(%StripExpand, 'custom_minimum_size', Vector2(0, get_viewport().get_visible_rect().size[1]), 3).set_trans(tween.TRANS_QUINT)
    tween.tween_property(%StripExpand, 'custom_minimum_size', Vector2(0, 10000), 0)

    if is_challenge_gameplay:
        tween.tween_property(%LowerGUI, 'visible', false, 0).set_delay(0.5)
        tween.tween_property(%LowerButtons, 'visible', true, 0)
    
    await tween.finished
    print('_async_animate_game_end ended')

func __update_current_challenge_id() -> void:
    if not _virtual_is_challenge_completed() or not is_challenge_gameplay:
        return
    
    ChallengesSaveData.current_challenge_id = max(
            ChallengesSaveData.get_challenge_id(
                    challenge_level,
                    game_mode,
            ),
            ChallengesSaveData.current_challenge_id,
    )

## In case it is a challenge gameplay child it must be implemented
func _virtual_is_challenge_completed() -> bool:
    return false

## In case it is a challenge gameplay child it must be implemented
func _virtual_init_challenge_config(_challenge_config_dict: Dictionary) -> void:
    challenge_level = _challenge_config_dict['challenge_level']
    challenge_config_dict = _challenge_config_dict

func _change_to_points_screen() -> void:
    var new_screen: PointsScreen = GlobalPreloaded.screens[Paths.POINTS_SCENE_PATH].instantiate()
    new_screen.gameplay_configuration = get_gameplay_configuration()
    new_screen.game_mode = game_mode
    new_screen.base_score = score
    new_screen.moves_made = lower_gui.moves_made
    new_screen.time_used_in_seconds = int(%UpperGUI.get_time_used())
    new_screen.frames_of_all_matched_cards = %LowerGUI.get_done_matched_cards_frames()

    requested_change_screen.emit(new_screen)

func _retry() -> void:
    var new_screen := get_gameplay_using_configuration_dict(
            get_gameplay_configuration()
    )

    requested_change_screen.emit(new_screen)

func _change_to_challenge_gameplay_selection_screen() -> void:
    GlobalAudio.start_music()
    var new_screen: ChallengeGameplaySelectionScreen = GlobalPreloaded.screens[Paths.CHALLENGE_GAMEPLAY_SELECTION_SCENE_PATH].instantiate()
    new_screen.challenge_level = challenge_level
    requested_change_screen.emit(new_screen)

func get_gameplay_configuration() -> Dictionary:
    return {
        'game_mode' = game_mode,
        'board_number_of_cards' = board_number_of_cards,
        'game_duration_in_seconds' = game_duration_in_seconds,
        'max_moves' = max_moves,
        'challenge_config_dict' = challenge_config_dict,
        'score_goal' = score_goal,
        'is_challenge_gameplay' = is_challenge_gameplay,
    }

static func get_gameplay_using_configuration_dict(gameplay_configuration: Dictionary) -> GameplayScreen:
    return get_gameplay(
        gameplay_configuration['game_mode'],
        gameplay_configuration['board_number_of_cards'],
        gameplay_configuration['game_duration_in_seconds'],
        gameplay_configuration['max_moves'],
        gameplay_configuration['challenge_config_dict'],
        gameplay_configuration['score_goal'],
    )

static func get_gameplay(
        _game_mode: GameplayConstants.Modes,
        _board_number_of_cards: int,
        _game_duration_in_seconds: int,
        _max_moves: int,
        _challenge_config_dict: Dictionary = {},
        _score_goal: int = -1) -> GameplayScreen:
    var gameplay_screen: GameplayScreen

    match _game_mode:
        GameplayConstants.Modes.INFINITE:
            gameplay_screen = GlobalPreloaded.screens[Paths.INFINITE_GAMEPLAY_SCENE_PATH].instantiate()
        GameplayConstants.Modes.CLASSIC:
            gameplay_screen = GlobalPreloaded.screens[Paths.CLASSIC_GAMEPLAY_SCENE_PATH].instantiate()
        GameplayConstants.Modes.CHALLENGE_REMEMBER_IT_ALL:
            gameplay_screen = GlobalPreloaded.screens[Paths.CHALLENGE_REMEMBER_IT_ALL_SCENE_PATH].instantiate()
        GameplayConstants.Modes.CHALLENGE_CLASSIC_RUSH:
            gameplay_screen = GlobalPreloaded.screens[Paths.CHALLENGE_CLASSIC_RUSH_SCENE_PATH].instantiate()
        GameplayConstants.Modes.CHALLENGE_EVERY_MOVE_COUNTS:
            gameplay_screen = GlobalPreloaded.screens[Paths.CHALLENGE_EVERY_MOVE_COUNTS_SCENE_PATH].instantiate()
        GameplayConstants.Modes.CHALLENGE_SHUFFLE_CAOS:
            gameplay_screen = GlobalPreloaded.screens[Paths.CHALLENGE_SHUFFLE_CAOS_SCENE_PATH].instantiate()
        GameplayConstants.Modes.CHALLENGE_TRAP_FIELD:
            gameplay_screen = GlobalPreloaded.screens[Paths.CHALLENGE_TRAP_FIELD_SCENE_PATH].instantiate()
        GameplayConstants.Modes.CHALLENGE_ULTIMATE_MATCH:
            gameplay_screen = GlobalPreloaded.screens[Paths.CHALLENGE_ULTIMATE_MATCH_SCENE_PATH].instantiate()
        _:
            print_stack()
            printerr('Mode ', _game_mode, ' not configured')
    
    if gameplay_screen.is_challenge_gameplay:
        gameplay_screen._virtual_init_challenge_config(_challenge_config_dict)

    gameplay_screen.board_number_of_cards = _board_number_of_cards
    gameplay_screen.game_duration_in_seconds = _game_duration_in_seconds
    gameplay_screen.max_moves = _max_moves
    gameplay_screen.score_goal = _score_goal

    return gameplay_screen

func _on_card_flipped(flipped_card: Card) -> void:
    pending_process_flipped_cards.append(flipped_card)
    
    if flipping_card_down:
        for timer: ForcibleTimer in %FlippedCardsTimers.get_children():
            timer.force_signal_and_free()
    else:
        __process_pending_flipped_cards()

func _on_game_timer_timeout() -> void:
    _safe_async_game_end_process_cards()

func _on_lower_gui_no_moves_left() -> void:
    _safe_async_game_ended()

func _on_upper_gui_pause_button_pressed() -> void:
    _pause_game()
    %PauseButtons.visible = true

func _on_pause_buttons_retry() -> void:
    _retry()

func _on_pause_buttons_resume() -> void:
    _resume_game()
    %PauseButtons.visible = false

func _on_pause_buttons_quit() -> void:
    %PauseButtons.visible = false
    _resume_game()
    if is_challenge_gameplay:
        _change_to_challenge_gameplay_selection_screen()
    else:
        _safe_async_game_end_process_cards(false)

func _on_next_button_pressed() -> void:
    GlobalAudio.play_normal_click()
    var challenge_id: int = ChallengesSaveData.get_challenge_id(
            challenge_level,
            game_mode,
    )

    var next := ChallengesSaveData.get_next_challenge_level_and_gameplay_type(challenge_id)
    var new_screen := ChallengeGameplaySelectionScreen.get_challenge_gameplay_screen(
            next[0],
            next[1]
    )

    requested_change_screen.emit(new_screen)

func _on_again_button_pressed() -> void:
    GlobalAudio.play_normal_click()
    _retry()

func _on_back_button_pressed() -> void:
    GlobalAudio.play_back_click()
    _change_to_challenge_gameplay_selection_screen()

func _notification(what: int) -> void:
    match what:
        NOTIFICATION_APPLICATION_PAUSED:
            if allow_player_inputs:
                _on_upper_gui_pause_button_pressed()
        NOTIFICATION_WM_GO_BACK_REQUEST:
            if paused:
                _on_pause_buttons_quit.call_deferred()
            else:
                if allow_player_inputs:
                    _on_upper_gui_pause_button_pressed()

func _on_pause() -> void:
    pass

func _on_resume() -> void:
    pass
