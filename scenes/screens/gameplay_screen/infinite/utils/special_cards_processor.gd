class_name SpecialCardsProcessor extends CardsProcessor

var effects_handler: EffectsHandler
var __is_to_check_matched = true

func _init(_animations: GameplayCardsAnimations, _effects_handler: EffectsHandler) -> void:
    super._init(_animations)
    effects_handler = _effects_handler

func async_check_card(card: Card, prev_card: Card = null):
    # NOTE: father is not async
    __is_to_check_matched = card.face != CardsConstants.CardSpriteFrame.FACE_SHUFFLE
    super.async_check_card(card, prev_card)
    await __async_process_on_flipped_effects(card, prev_card)

func async_check_match(card_1: Card, card_2: Card):
    if not __is_to_check_matched:
        __is_to_check_matched = true
        return
    
    await effects_handler.async_check_and_apply_random_effects_cards(card_1, card_2)

    await super.async_check_match(card_1, card_2)

    if last_check_was_match:
        await __async_process_on_matched_effects(card_1, card_2)

func __async_process_on_flipped_effects(card: Card, prev_card: Card):
    match card.face:
        CardsConstants.CardSpriteFrame.FACE_BOMB:
            effects_handler.trigger_bomb_effect(card)
        CardsConstants.CardSpriteFrame.FACE_LOCK:
            await effects_handler.async_trigger_lock_effect(card, prev_card)
        CardsConstants.CardSpriteFrame.FACE_TIME:
            effects_handler.trigger_time_effect(card)
        CardsConstants.CardSpriteFrame.FACE_SHUFFLE:
            await effects_handler.async_trigger_shuffle_effect([card])
        CardsConstants.CardSpriteFrame.FACE_THIEF:
            await effects_handler.async_trigger_thief_effect(prev_card)

func __async_process_on_matched_effects(card_1: Card, card_2: Card):
    match card_1.face:
        CardsConstants.CardSpriteFrame.FACE_DOUBLE:
            effects_handler.trigger_double_effect()
        CardsConstants.CardSpriteFrame.FACE_EYES:
            await effects_handler.async_trigger_effect_eyes()
        CardsConstants.CardSpriteFrame.FACE_ODDS:
            effects_handler.trigger_show_odds_effect()
        CardsConstants.CardSpriteFrame.FACE_EVENS:
            effects_handler.trigger_show_evens_effect()
        CardsConstants.CardSpriteFrame.FACE_SHUFFLE:
            await effects_handler.async_trigger_shuffle_effect([card_1, card_2])
        CardsConstants.CardSpriteFrame.FACE_BOMB:
            effects_handler.deactivate_bomb()
        CardsConstants.CardSpriteFrame.FACE_LOCK:
            effects_handler.unlock_all_locked_cards()
        CardsConstants.CardSpriteFrame.FACE_TIME:
            effects_handler.deactivate_time()