class_name ChallengeRememberItAllGameplayScreen extends ClassicGameplay

@export var show_all_cards_duration_in_seconds = 10

func _init() -> void:
    game_mode = GameplayConstants.Modes.CHALLENGE_REMEMBER_IT_ALL
    is_challenge_gameplay = true

func _ready() -> void:
    await super._ready()

    time_for_flipped_cards_to_turn_down_by_itself = 2

    __safe_async_show_all_cards()

func __safe_async_show_all_cards() -> void:
    callable_queue.add_queue(__async_show_all_cards)

func __async_show_all_cards() -> void:
    allow_player_inputs = false
    for card: Card in board.cards:
        card.turn_face_up(false)

    await get_tree().create_timer(show_all_cards_duration_in_seconds).timeout

    for card: Card in board.cards:
        if not flipped_cards.has(card):
            card.turn_face_dn()
    
    allow_player_inputs = true

func _virtual_init_challenge_config(_challenge_config_dict):
    super._virtual_init_challenge_config(_challenge_config_dict)
    show_all_cards_duration_in_seconds = _challenge_config_dict['show_all_cards_duration_in_seconds']

func _virtual_is_challenge_completed() -> bool:
    return board.number_of_cards == total_matched_cards
