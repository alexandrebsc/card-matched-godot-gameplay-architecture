class_name InifiniteGameplay extends GameplayScreen


var effects_handler: EffectsHandler
var points_calculator := PointsCalculator.new()
@onready var effetcs_animations_container = %EffetcsAnimationsContainer
@onready var combo_animations: ComboAnimations = %ComboAnimations
@onready var effects_audio: AudioStreamPlayer = %EffectsAudio
@onready var wick_burning_audio: AudioStreamPlayer = %WickBurningAudio
@onready var time_ticking_audio: AudioStreamPlayer = %TimeTickingAudio


func _init() -> void:
    game_mode = GameplayConstants.Modes.INFINITE

func _ready() -> void:
    if card_pair_generator == null:
        card_pair_generator = SpecialRandomCardsPairsGenerator.new(board_number_of_cards, 30)

    effects_handler = EffectsHandler.new(self) 
    add_child(effects_handler)

    pause.connect(effects_handler._on_gameplay_pause)
    resume.connect(effects_handler._on_gameplay_resume)

    cards_processor = SpecialCardsProcessor.new(%GameplayCardsAnimations, effects_handler)
    
    await super._ready()

func _async_add_cards_to_free_board_spaces(animated: bool = false) -> void:
    while board.free_spaces_indexes.size() > 0:
        var random_index = randi() % board.free_spaces_indexes.size()
        _add_card_to_board(board.free_spaces_indexes[random_index], animated)
    
    board.update_cards_positions()
    await _async_wait_just_add_cards()

func _add_card_to_board(index: int, animated: bool = false) -> void:
    if card_pair_generator.forced_next.size() > 0:
        _add_card_face_to_board(card_pair_generator.forced_next.pop_front(), index, animated)
        return

    var face_to_add: int = card_pair_generator.get_next()

    if CardsConstants.NO_PAIRS_FRAMES.has(face_to_add):
        card_pair_generator.force_remove_face_from_stack(face_to_add)

    if CardsConstants.MUST_HAVE_PAIR_ON_BOARD_FRAMES.has(face_to_add):
        var free_spaces := Array(board.free_spaces_indexes)
        free_spaces.erase(index)

        for card in board.cards:
            if card.turned_times <= 0 and not CardsConstants.MUST_HAVE_PAIR_ON_BOARD_FRAMES.has(card.face):
                free_spaces.append(card)
        
        if free_spaces.size() <= 0:
            card_pair_generator.force_face_into_stack(face_to_add)
            return

        var pair_index = free_spaces.pick_random()
        if pair_index is Card:
            card_pair_generator.force_face_into_stack(pair_index.face)
            pair_index.face = face_to_add
        else:
            _add_card_face_to_board(face_to_add, pair_index, animated)
        
        card_pair_generator.force_remove_face_from_stack(face_to_add)
    
    _add_card_face_to_board(face_to_add, index, animated)

func _add_card_face_to_board(face: int, index: int, animated: bool = false) -> void:
    var card := card_scene.instantiate() as Card
    
    card.init(face, index, animated)
    __connect_card_signals(card)
    board.async_add_card(card)
    just_add_cards.append(card)

func _async_process_flipped_card(flipped_card: Card) -> void:
    await super._async_process_flipped_card(flipped_card)

    if flipped_cards.size() % 2 != 0:
        return

    var is_there_cards_unflipped := board.number_of_cards - flipped_cards.size() >= 2
    if cards_processor.last_check_was_match and is_there_cards_unflipped:
        return
    
    var matched_cards_copy := cards_processor.matched_cards.duplicate() 
    await _async_timed_turn_flipped_cards_down()

    _update_score(matched_cards_copy)
    await _async_display_pending_tutorial_pop_ups(1)
    await _async_replace_matching_cards(matched_cards_copy)

func _update_score(_matched_cards: Array):
    var points_and_combos := points_calculator.get_points_and_combos(_matched_cards)
    score += points_and_combos[0]

func _async_replace_matching_cards(_matched_cards: Array) -> void:
    if _matched_cards.size() <= 0:
        return

    for card: Card in _matched_cards:
        board.remove_card(card)
        if not card.has_been_a_random_face:
            card_pair_generator.add_to_possible_faces(card.face)
        card.queue_free()

    await _async_add_cards_to_free_board_spaces(true)

func _async_game_end_process_cards(animated: bool = true) -> void:
    allow_player_inputs = false
    var matched_cards_copy := cards_processor.matched_cards.duplicate()
    await _async_timed_turn_flipped_cards_down()
    
    if matched_cards_copy.size() > 0:
        _update_score(matched_cards_copy)
    await _async_game_ended(animated)