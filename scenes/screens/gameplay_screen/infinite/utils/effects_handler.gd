class_name EffectsHandler extends Node


const FLIPPED_SHUFFLE_STREAM = preload(Paths.FLIPPED_SHUFFLE_AUDIO_PATH)
const THIEF_STREAM = preload(Paths.THIEF_AUDIO_PATH)
const LOCK_STREAM = preload(Paths.LOCK_AUDIO_PATH)
const UNLOCK_STREAM = preload(Paths.UNLOCK_AUDIO_PATH)
const RANDOM_CARD_STREAM = preload(Paths.RANDOM_CARD_AUDIO_PATH)

const effect_disappear_animation = preload(Paths.EFFECT_DISAPPEAR_ANIMATION_SCENE_PATH)

var processing_sync_effect: bool

var board: Board
var lower_gui: LowerGUI
var card_pair_generator: RandomCardsPairsGenerator
var points_calculator: PointsCalculator
var gameplay_screen: InifiniteGameplay

var double_effect_tween: Tween
var odds_effect_tween: Tween
var evens_effect_tween: Tween
var bomb_effect_tween: Tween
var time_effect_tween: Tween

var audio_streams_resume: Array

var is_lock_effect_active: bool = false

var __delta_last_effects_process: float = 0

func _init(_gameplay_screen: InifiniteGameplay) -> void:
    lower_gui = _gameplay_screen.lower_gui
    board = _gameplay_screen.board
    points_calculator = _gameplay_screen.points_calculator
    card_pair_generator = _gameplay_screen.card_pair_generator
    gameplay_screen = _gameplay_screen

func _process(delta: float) -> void:
    __delta_last_effects_process += delta

    if __delta_last_effects_process > 0.1:
        _process_effects()
        __delta_last_effects_process = 0

func _process_effects():
    _process_effects_backs()

func _process_effects_backs(disable_odds: bool = false, disable_evens: bool = false):
    var force_process :=  disable_evens or disable_evens
    if evens_effect_tween != null or odds_effect_tween != null or force_process:
        var allow_odd := (
                odds_effect_tween != null 
                and odds_effect_tween.is_valid() 
                and not disable_odds
        )
        var allow_even := (
                evens_effect_tween != null 
                and evens_effect_tween.is_valid() 
                and not disable_evens
        )
        
        __set_cards_backs_odds_evens(allow_odd, allow_even)

func __set_cards_backs_odds_evens(allow_odd: bool, allow_even: bool) -> void:
    for card: Card in board.cards:
        if CardsConstants.is_numerical_face(card.face):
            var card_num: int = CardsConstants.get_card_numerial_value(card.face)

            if allow_even and card_num % 2 == 0:
                card.update_back(CardsConstants.CardSpriteFrame.BACK_EVEN)
                continue

            if allow_odd and card_num % 2 == 1:
                card.update_back(CardsConstants.CardSpriteFrame.BACK_ODDS)
                continue
                
        card.update_back(CardsConstants.CardSpriteFrame.BACK)

func async_check_and_apply_random_effects_cards(card_1: Card, card_2: Card):
    await async_check_and_apply_joker(card_1, card_2)
    await async_check_and_apply_face_random(card_1, card_2)

func async_check_and_apply_face_random(card_1: Card, card_2: Card):
    if (
            card_1.face == CardsConstants.CardSpriteFrame.FACE_RANDOM
            and card_2.face == CardsConstants.CardSpriteFrame.FACE_RANDOM
    ):
        var new_face = __get_random_face()
        var animation_seed := randi()
        
        gameplay_screen.allow_player_inputs = false
        GlobalAudio.play_sound_effect(gameplay_screen.effects_audio, RANDOM_CARD_STREAM)
        card_1.async_play_randonize_face_animation(new_face, animation_seed)
        await card_2.async_play_randonize_face_animation(new_face, animation_seed)
        
        gameplay_screen.allow_player_inputs = true

        card_pair_generator.add_to_possible_faces(CardsConstants.CardSpriteFrame.FACE_RANDOM)

func __get_random_face(normal_chance: int = 1,  special_chance: int = 5) -> int:
    var possible_face := Array()

    for __ in range(normal_chance):
        possible_face.append(CardsConstants.NORMAL_FACES_FRAMES.pick_random())

    for __ in range(special_chance):
        possible_face.append(CardsConstants.RANDOM_ALLOWED_SPECIAL_FACES_FRAMES.pick_random())

    return possible_face.pick_random()

func async_check_and_apply_joker(card_1: Card, card_2: Card):
    if card_1.face == CardsConstants.CardSpriteFrame.FACE_JOKER:
        await __async_force_replace_real_pair_from_board_or_stack(card_2)
        card_1.play_joker_animation(card_2)
    elif card_2.face == CardsConstants.CardSpriteFrame.FACE_JOKER:        
        await __async_force_replace_real_pair_from_board_or_stack(card_1)
        card_2.play_joker_animation(card_1)

func __async_force_replace_real_pair_from_board_or_stack(card: Card):
    if CardsConstants.NO_PAIRS_FRAMES.has(card.face):
        return

    for pair_card: Card in board.cards:
        if (
                card.index != pair_card.index
                and card.face == pair_card.face
        ):
            if pair_card.turned_times <= 0:
                await gameplay_screen._async_replace_not_flipped_card(pair_card)
            else:
                if CardsConstants.MUST_HAVE_PAIR_ON_BOARD_FRAMES.has(pair_card.face):
                    var possibles_replace_cards := Array()
                    for other_card: Card in board.cards:
                        if (
                                other_card.turned_times <= 0
                                and not CardsConstants.MUST_HAVE_PAIR_ON_BOARD_FRAMES.has(other_card.face)
                        ):
                            possibles_replace_cards.append(other_card)
                    
                    card_pair_generator.forced_next.append(pair_card.face)
                    if possibles_replace_cards.size() > 0:
                        var random_card : Card = possibles_replace_cards.pick_random()
                        await gameplay_screen._async_replace_not_flipped_card(random_card)
                else:
                    card_pair_generator.force_face_into_stack(pair_card.face)
            return
    
    card_pair_generator.force_remove_face_from_stack(card.face)
    card_pair_generator.add_to_possible_faces(card.face)

func trigger_double_effect(duration: float = 10) -> void:
    if double_effect_tween != null:
        double_effect_tween.kill()

    double_effect_tween = create_tween()
    lower_gui.display_effect_progress(
            CardsConstants.CardSpriteFrame.FACE_DOUBLE,
            duration
    )

    double_effect_tween.tween_property(points_calculator, 'multiplier', 2, 0)
    double_effect_tween.tween_property(points_calculator, 'multiplier', 1, 0).set_delay(duration)
    
    __display_effect(CardsConstants.CardSpriteFrame.FACE_DOUBLE)

func trigger_show_odds_effect(duration: float = 20) -> void:
    if odds_effect_tween != null:
        odds_effect_tween.kill()
    
    lower_gui.display_effect_progress(
            CardsConstants.CardSpriteFrame.FACE_ODDS,
            duration
    )

    odds_effect_tween = create_tween()
    
    odds_effect_tween.tween_callback(
        _process_effects_backs.bind(true, false)
    ).set_delay(duration)

    odds_effect_tween.tween_callback(odds_effect_tween.kill)
    __display_effect(CardsConstants.CardSpriteFrame.FACE_ODDS)

func trigger_show_evens_effect(duration: float = 20) -> void:
    if evens_effect_tween != null:
        evens_effect_tween.kill()
    
    lower_gui.display_effect_progress(
            CardsConstants.CardSpriteFrame.FACE_EVENS,
            duration
    )

    evens_effect_tween = create_tween()
    
    evens_effect_tween.tween_callback(
        _process_effects_backs.bind(true, false)
    ).set_delay(duration)

    evens_effect_tween.tween_callback(evens_effect_tween.kill)
    __display_effect(CardsConstants.CardSpriteFrame.FACE_EVENS)

func trigger_bomb_effect(card: Card, duration: float = 10) -> void:
    if (
            bomb_effect_tween != null 
            and bomb_effect_tween.is_valid() 
            and bomb_effect_tween.is_running()
    ):
        return

    GlobalAudio.play_sound_effect(gameplay_screen.wick_burning_audio)
    lower_gui.display_effect_progress(
            CardsConstants.CardSpriteFrame.FACE_BOMB,
            duration
    )

    bomb_effect_tween = create_tween()
    bomb_effect_tween.tween_callback(_async_explode_bomb.bind(card)).set_delay(duration)
    __display_effect(CardsConstants.CardSpriteFrame.FACE_BOMB)

func _async_explode_bomb(card: Card):
    await card.async_play_explosion_animation()
    gameplay_screen.score -= 10
    
    print('callable_queue to explode bomb at card index ', card.index)
    gameplay_screen.callable_queue.add_queue(
            _async_remove_card_and_its_pair.bind(card)
    )

func deactivate_bomb() -> void:
    print('deactivate_bomb called')
    if bomb_effect_tween != null:
        bomb_effect_tween.kill()
    
    gameplay_screen.wick_burning_audio.stop()
    lower_gui.stop_display_effect_progress(CardsConstants.CardSpriteFrame.FACE_BOMB)
    gameplay_screen.score += 5

func trigger_time_effect(card: Card, duration: float = 10) -> void:
    if (
            time_effect_tween != null 
            and time_effect_tween.is_valid() 
            and time_effect_tween.is_running()
    ):
        return

    GlobalAudio.play_sound_effect(gameplay_screen.time_ticking_audio)
    lower_gui.display_effect_progress(
            CardsConstants.CardSpriteFrame.FACE_TIME,
            duration
    )

    time_effect_tween = create_tween()
    time_effect_tween.tween_callback(__async_end_time.bind(card)).set_delay(duration)
    __display_effect(CardsConstants.CardSpriteFrame.FACE_TIME)

func __async_end_time(card: Card):
    await card.aync_play_time_ended_animation()
    
    print('callable_queue to end timer at card index ', card.index)
    gameplay_screen.callable_queue.add_queue(
            _async_remove_card_and_its_pair.bind(card)
    )

func deactivate_time() -> void:
    print('deactivate_time called')

    if time_effect_tween != null:
        time_effect_tween.kill()
    
    gameplay_screen.time_ticking_audio.stop()
    lower_gui.stop_display_effect_progress(CardsConstants.CardSpriteFrame.FACE_TIME)
    gameplay_screen.score += 5

func async_trigger_lock_effect(trigger_card: Card, prev_card: Card, number_of_locks: int = 4) -> void:
    if (
            prev_card != null 
            and (
                    prev_card.face == CardsConstants.CardSpriteFrame.FACE_LOCK
                    or prev_card.face == CardsConstants.CardSpriteFrame.FACE_JOKER    
                )
    ):
        return
    assert(number_of_locks < (board.number_of_cards - 2), 'Trying to lock more cards than possible')
    await __async_no_player_input_process_wrapper(__trigger_lock_effect.bind(trigger_card, number_of_locks))

func __trigger_lock_effect(trigger_card: Card, number_of_locks: int) -> void:
    if is_lock_effect_active:
        return

    is_lock_effect_active = true
    var cards_to_lock := __get_cards_to_lock(trigger_card, number_of_locks)

    for card in cards_to_lock:
        __lock_card(card)
    
    GlobalAudio.play_sound_effect(gameplay_screen.effects_audio, LOCK_STREAM)
    __display_effect(CardsConstants.CardSpriteFrame.FACE_LOCK)

func __get_cards_to_lock(trigger_card: Card, number_of_locks: int) -> Array:
    var cards_to_lock := gameplay_screen.flipped_cards.duplicate()

    cards_to_lock.erase(trigger_card)

    while cards_to_lock.size() != number_of_locks:
        if cards_to_lock.size() > number_of_locks:
            var random_index = randi() % cards_to_lock.size()
            cards_to_lock.remove_at(random_index)

        elif cards_to_lock.size() < number_of_locks:
            var possible_to_lock_card := board.cards.pick_random() as Card
            
            if (
                possible_to_lock_card.face == CardsConstants.CardSpriteFrame.FACE_LOCK
                or cards_to_lock.has(possible_to_lock_card)
            ):
                continue
            
            cards_to_lock.append(possible_to_lock_card)
    
    return cards_to_lock

func __lock_card(card: Card) -> void:
    __force_card_face_dn(card)
    card.locked = true

func __force_card_face_dn(card: Card) -> void:
    if card.match_card_pair != null:
        gameplay_screen.cards_processor.matched_cards.erase(card)
        gameplay_screen.cards_processor.matched_cards.erase(card.match_card_pair)
        card.match_card_pair.turn_face_dn()

    gameplay_screen.flipped_cards.erase(card)
    gameplay_screen.flipped_cards.erase(card.match_card_pair)

func unlock_all_locked_cards() -> void:
    gameplay_screen.callable_queue.add_queue(
        __unlock_all_locked_cards
    )

func __unlock_all_locked_cards() -> void:
    GlobalAudio.play_sound_effect(gameplay_screen.effects_audio, UNLOCK_STREAM)

    for card:Card in board.cards:
        card.locked = false
    
    is_lock_effect_active = false

func async_trigger_effect_eyes(duration: float = 3) -> void:
    await __async_no_player_input_process_wrapper(__async_trigger_effect_eyes.bind(duration))

func __async_trigger_effect_eyes(duration: float) -> void:
    __display_effect(CardsConstants.CardSpriteFrame.FACE_EYES)

    for card: Card in board.cards:
        card.turn_face_up(false)

    await get_tree().create_timer(duration).timeout

    for card: Card in board.cards:
        if not gameplay_screen.flipped_cards.has(card):
            card.turn_face_dn()

func async_trigger_shuffle_effect(shuffle_cards: Array) -> void:
    await __async_no_player_input_process_wrapper(__async_trigger_shuffle_effect.bind(shuffle_cards))

func __async_trigger_shuffle_effect(shuffle_cards: Array) -> void:
    print('Shuffle effect activated')
    
    __display_effect(CardsConstants.CardSpriteFrame.FACE_SHUFFLE)
    
    GlobalAudio.play_sound_effect(gameplay_screen.effects_audio, FLIPPED_SHUFFLE_STREAM)

    await get_tree().create_timer(1).timeout

    var possibles_index := range(board.number_of_cards)
    for card: Card in board.cards:
        var random_index = possibles_index.pick_random()
        card.index = random_index
        possibles_index.erase(random_index)
    
    board.update_cards_positions()

    await get_tree().create_timer(1).timeout

    if shuffle_cards.size() <= 0:
        return
    
    for card in shuffle_cards:
        gameplay_screen.cards_processor.matched_cards.erase(card)
    await __async_replace_flipped_cards(shuffle_cards)

func async_trigger_thief_effect(prev_card: Card) -> void:
    await __async_no_player_input_process_wrapper(__async_trigger_thief_effect.bind(prev_card))
    
func __async_trigger_thief_effect(prev_card: Card) -> void:
    if (
            gameplay_screen.cards_processor.matched_cards.size() > 1 
            and gameplay_screen.flipped_cards.size() > 1
            and (
                    prev_card == null
                    or gameplay_screen.flipped_cards.size() % 2 != 0
                    or not [
                        CardsConstants.CardSpriteFrame.FACE_THIEF,
                        CardsConstants.CardSpriteFrame.FACE_JOKER,
                    ].has(prev_card.face)
                )
    ):
        GlobalAudio.play_sound_effect(gameplay_screen.effects_audio, THIEF_STREAM)
        __display_effect(CardsConstants.CardSpriteFrame.FACE_THIEF)
        await __async_replace_flipped_cards(gameplay_screen.cards_processor.matched_cards)
        gameplay_screen.cards_processor.matched_cards.clear()
        
        if gameplay_screen.flipped_cards.size() > 1:
            await get_tree().create_timer(1).timeout
            gameplay_screen._async_timed_turn_flipped_cards_down(false)

func __async_no_player_input_process_wrapper(callable: Callable):
    gameplay_screen.allow_player_inputs = false

    await callable.call()
    gameplay_screen.allow_player_inputs = true

func _async_remove_card_and_its_pair(card: Card) -> void:
    print('_async_remove_card_and_its_pair at index ', card.index)
    await __async_force_replace_real_pair_from_board_or_stack(card)
    await __async_replace_flipped_cards([card])

func __async_replace_flipped_cards(cards: Array) -> void:
    for card in cards:
        board.remove_card(card)
        gameplay_screen.flipped_cards.erase(card)
        card.queue_free()
    
    await gameplay_screen._async_add_cards_to_free_board_spaces(true)

func __display_effect(card_effect_frame: CardsConstants.CardSpriteFrame):
    var effect_scene = effect_disappear_animation.instantiate() as EffectDisappearAnimation
    effect_scene.effect_type = card_effect_frame
    gameplay_screen.effetcs_animations_container.add_child(effect_scene)

func _on_gameplay_pause():
    for tween: Tween in [double_effect_tween, odds_effect_tween, evens_effect_tween, bomb_effect_tween, time_effect_tween]:
        if tween != null and tween.is_valid():
            tween.pause()
    
    for audio_effects: AudioStreamPlayer in [gameplay_screen.wick_burning_audio, gameplay_screen.time_ticking_audio]:
        if audio_effects.playing:
            audio_streams_resume.append(audio_effects)
            audio_effects.stream_paused = true

func _on_gameplay_resume():
    for tween: Tween in [double_effect_tween, odds_effect_tween, evens_effect_tween, bomb_effect_tween, time_effect_tween]:
        if tween != null and tween.is_valid():
            tween.play()

    for audio_effects: AudioStreamPlayer in audio_streams_resume:
        audio_effects.stream_paused = false
    
    audio_streams_resume.clear()