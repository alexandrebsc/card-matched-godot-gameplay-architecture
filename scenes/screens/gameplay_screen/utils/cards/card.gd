class_name Card extends Control

signal player_flipped_card(card)

const MATCHED_NORMAL_STREAM = preload(Paths.MATCHED_NORMAL_AUDIO_PATH)
const MATCHED_ESPECIAL_STREAM = preload(Paths.MATCHED_SPECIAL_AUDIO_PATH)
const MATCHED_THIEF_STREAM = preload(Paths.JAIL_CLOSING_AUDIO_PATH)
const NEW_CARD_AUDIO_STREAM = preload(Paths.NEW_CARD_AUDIO_PATH)
const EXPLOSION_STREAM = preload(Paths.EXPLOSION_AUDIO_PATH)
const JOKER_CARD_STREAM = preload(Paths.JOKER_CARD_AUDIO_PATH)

@export var disable: bool = false
@export var animated_ready: bool = false
@export var face: int
@export var index: int
@export var back: int = CardsConstants.CardSpriteFrame.BACK

var match_card_pair
var on_match_tween_override: Tween = null
var current_frame: int
var has_been_a_random_face: bool
var locked: bool:
    set(value):
        if locked == value:
            return
        if value:
            update_back(CardsConstants.CardSpriteFrame.BACK_LOCKED)
            if flipped_up:
                turn_face_dn()
            disable = true
        else:
            disable = false
            update_back(CardsConstants.CardSpriteFrame.BACK)
        locked = value

    get():
        return locked

@onready var flipped_up: bool = false
@onready var turned_times: int = 0
@onready var animations_card := %AnimationCard as AnimationPlayer

func _ready() -> void:
    %Sprite2D.frame = back
    current_frame = back
    
    if animated_ready:
        %AnimationCard.play(&'grow')
    else:
        %Sprite2D.scale = Vector2(1, 1)

func _async_wait_animation() -> void:
    if %AnimationCard.is_playing():
        await %AnimationCard.animation_finished

func init(_face: int, _index: int, _animated_ready: bool = false):
    self.index = _index
    self.face = _face
    self.animated_ready = _animated_ready

    has_been_a_random_face = (_face == CardsConstants.CardSpriteFrame.FACE_RANDOM)

func turn_invisible() -> void:
    disable = true
    %Sprite2D.visible = false

func turn_face_up(emits_signal: bool = true) -> void:
    if flipped_up or disable:
        return

    flipped_up = true
    current_frame = face

    GlobalAudio.play_sound_effect(%FlippedUpAudio)
    %AnimationCard.play(&'turning_to_face')
    turned_times += 1
    if emits_signal:
        player_flipped_card.emit(self)

func turn_face_dn() -> void:
    if not flipped_up or disable:
        return

    if on_match_tween_override != null and on_match_tween_override.is_valid():
        on_match_tween_override.kill()
    
    %AnimationEffect.play(&'RESET')

    flipped_up = false
    current_frame = back

    GlobalAudio.play_sound_effect(%FlippedDnAudio)
    %AnimationCard.play(&'turning_to_back')

func async_play_matched_cards_animation(matched_animation_idx: int) -> void:
    if on_match_tween_override != null and on_match_tween_override.is_valid():
        on_match_tween_override.play()
        await on_match_tween_override.finished
        on_match_tween_override = null
        return

    if CardsConstants.RANDOM_FACES_FRAMES.has(face):
        %AnimationEffect.play(&'matched_random')
    elif face == CardsConstants.CardSpriteFrame.FACE_THIEF:
        %AnimationEffect.play(&'matched_thief')
    elif CardsConstants.SPECIAL_FACES_FRAMES.has(face):
        %AnimationEffect.play(&'matched_card_circular')
    else:
        match matched_animation_idx:
            0:
                %AnimationEffect.play(&'matched_card')
            1:
                %AnimationEffect.play(&'matched_card_backwards')
            2:
                %AnimationEffect.play(&'matched_card_inverted')
            3:
                %AnimationEffect.play(&'matched_card_inverted_backwards')
    
    await %AnimationEffect.animation_finished

func async_play_explosion_animation() -> void:
    GlobalAudio.play_sound_effect(%EffectAudio, EXPLOSION_STREAM)
    print('async_play_explosion_animation')
    disable = true
    %AnimationCardInsideEffect.play(&'explode')
    await %AnimationCardInsideEffect.animation_finished

func aync_play_time_ended_animation() -> void:
    print('aync_play_time_ended_animation')
    disable = true
    %AnimationCardInsideEffect.play(&'fade')
    await %AnimationCardInsideEffect.animation_finished

func async_play_randonize_face_animation(final_face: int, animation_seed: int) -> void:
    on_match_tween_override = create_tween()
    on_match_tween_override.stop()
    on_match_tween_override.tween_callback(__play_effect_animation.bind('matched_random'))
    
    var tween = create_tween()

    var generator := RandomNumberGenerator.new()
    generator.seed = animation_seed

    tween.tween_callback(__play_effect_animation.bind('matched_card_circular'))
    tween.tween_interval(0.5)

    var rand_values_used := [final_face, face]

    for i in range(7):
        var rand_value := face

        while rand_values_used.has(rand_value):
            rand_value = generator.randi_range(0, CardsConstants.MAX_CARD_FRAME)

        tween.tween_property(
                %Sprite2D, 
                'frame', 
                rand_value,
                0.07
        )

    tween.tween_property(%Sprite2D, 'frame', final_face, 0.05)
    tween.tween_interval(0.2)
    
    await tween.finished
    face = final_face

func play_joker_animation(card_to_match: Card) -> void:
    if card_to_match.face == CardsConstants.CardSpriteFrame.FACE_JOKER:
        __play_joker_matched_audio()
        return

    if card_to_match.face == CardsConstants.CardSpriteFrame.FACE_RANDOM:
        face = card_to_match.face
        return

    var INITIAL_DELAY := 0.15

    face = card_to_match.face

    on_match_tween_override = get_tree().create_tween()
    on_match_tween_override.stop()
    on_match_tween_override.tween_callback(__play_joker_matched_audio)
    on_match_tween_override.tween_property(%EffectsSprite2D,'modulate',Color(1,1,1,1),0).set_delay(INITIAL_DELAY)
    on_match_tween_override.tween_property(%EffectsSprite2D,'visible',true,0)
    on_match_tween_override.tween_property(%EffectsSprite2D,'frame',110,0)
    on_match_tween_override.tween_property(%EffectsSprite2D,'frame',116,0.48)
    on_match_tween_override.tween_callback(__joker_update_face_if_flipped_up)
    on_match_tween_override.tween_property(%EffectsSprite2D,'frame',119,0.24)
    on_match_tween_override.tween_property(%EffectsSprite2D,'visible',false,0).set_delay(0.08)
    
    var matched_tween := get_tree().create_tween()
    matched_tween.stop()
    matched_tween.tween_callback(card_to_match.__play_effect_animation.bind('matched_random')).set_delay(INITIAL_DELAY)
    
    card_to_match.on_match_tween_override = matched_tween

func __play_joker_matched_audio() -> void:
    GlobalAudio.play_sound_effect(%EffectAudio, JOKER_CARD_STREAM)

func __joker_update_face_if_flipped_up() -> void:
    if flipped_up:
        if not %Sprite2D.frame != current_frame:
            %Sprite2D.frame = face

        current_frame = face

func __play_effect_animation(animation: String) -> void:
    %AnimationEffect.play(animation)
    await %AnimationEffect.animation_finished

func update_back(new_back: int, force: bool = false):
    if not force:
        if back == new_back or disable:
            return

    back = new_back
    if not flipped_up:
        if not %Sprite2D.frame != current_frame:
            %Sprite2D.frame = new_back

        current_frame = new_back

func _on_clickable_rectangle_clicked() -> void:
    if disable or flipped_up or not GameplayScreen.allow_player_inputs:
        return

    turn_face_up()

func card_matched(card_pair: Card) -> void:
    match_card_pair = card_pair
    __play_matched_audio()
    card_pair.match_card_pair = self

func __play_matched_audio() -> void:
    if (
            has_been_a_random_face 
            or match_card_pair.has_been_a_random_face 
            or CardsConstants.RANDOM_FACES_FRAMES.has(face)
    ):
        return
    elif face == CardsConstants.CardSpriteFrame.FACE_THIEF:
        GlobalAudio.play_sound_effect(%CardsAudio, MATCHED_THIEF_STREAM)
    elif CardsConstants.SPECIAL_FACES_FRAMES.has(face):
        GlobalAudio.play_sound_effect(%CardsAudio, MATCHED_ESPECIAL_STREAM)
    else:
        GlobalAudio.play_sound_effect(%CardsAudio, MATCHED_NORMAL_STREAM)

func reset_match_pair() -> void:
    match_card_pair = null

func _on_animation_card_animation_finished(anim_name:StringName) -> void:
    if anim_name == &'turning_to_face' or anim_name == &'turning_to_back':
        %Sprite2D.frame = current_frame

func _on_pause() -> void:
    pass

func _on_resume() -> void:
    pass