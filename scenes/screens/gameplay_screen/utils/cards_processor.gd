class_name CardsProcessor extends RefCounted

var animations: GameplayCardsAnimations
var matched_cards: Array[Card]
var last_check_was_match: bool

func _init(_animations: GameplayCardsAnimations) -> void:
    last_check_was_match = false
    animations = _animations

func async_clear_matched_cards():
    await animations.async_play_move_to_lower_gui_animation(matched_cards)
    matched_cards.clear()

# NOTE: child implementation is async
func async_check_card(card: Card, _prev_card: Card = null):
    TutorialsSaveData.add_to_pending_card_tutorials(card.face)

func async_check_match(card_1: Card, card_2: Card):
    if card_1.face == card_2.face and not card_1.disable and not card_2.disable:
        card_1.card_matched(card_2)
        matched_cards.append_array([card_1, card_2])
        await animations.async_parallel_play_matched_cards_animation([card_1, card_2])
        last_check_was_match = true
    else:
        last_check_was_match = false