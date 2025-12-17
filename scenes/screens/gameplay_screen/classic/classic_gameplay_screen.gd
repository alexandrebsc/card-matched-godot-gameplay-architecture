class_name ClassicGameplay extends GameplayScreen

@onready var total_matched_cards: int = 0

func _init() -> void:
    game_mode = GameplayConstants.Modes.CLASSIC

func _ready() -> void:
    assert(board_number_of_cards % 2 == 0, 'Classic games only allow for a even number of cards.')
    var max_number_of_cards = CardsConstants.NORMAL_FACES_FRAMES.size()
    assert(board_number_of_cards <= max_number_of_cards, 'Classic games can\'t exceed the maximum of %d cards.' % max_number_of_cards)
    
    await  super._ready()

func _async_process_flipped_card(flipped_card: Card) -> void:
    await super._async_process_flipped_card(flipped_card)

    if flipped_cards.size() % 2 != 0:
        return

    if cards_processor.last_check_was_match:
        total_matched_cards += 2
        score += 2
        
        if board.number_of_cards == total_matched_cards:
            _safe_async_game_end_process_cards()

        return
    
    await _async_timed_turn_flipped_cards_down()
