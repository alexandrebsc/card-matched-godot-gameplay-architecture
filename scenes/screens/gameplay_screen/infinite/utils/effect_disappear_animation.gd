@tool

class_name EffectDisappearAnimation extends Control

signal configuration_updated

enum EffectsSpriteFrame {
    LOCK = 100,
    THIEF = 101,
    BOMB = 102,
    SHUFFLE = 103,
    EVENS = 104,
    TIME = 105,
    ODDS = 106,
    EYES = 107,
    DOUBLE = 108,
}

const MAP_FACE_TO_EFFECT = {
    CardsConstants.CardSpriteFrame.FACE_DOUBLE: EffectsSpriteFrame.DOUBLE,
    CardsConstants.CardSpriteFrame.FACE_EYES: EffectsSpriteFrame.EYES,
    CardsConstants.CardSpriteFrame.FACE_ODDS: EffectsSpriteFrame.ODDS,
    CardsConstants.CardSpriteFrame.FACE_EVENS: EffectsSpriteFrame.EVENS,
    CardsConstants.CardSpriteFrame.FACE_TIME: EffectsSpriteFrame.TIME,
    CardsConstants.CardSpriteFrame.FACE_SHUFFLE: EffectsSpriteFrame.SHUFFLE,
    CardsConstants.CardSpriteFrame.FACE_BOMB: EffectsSpriteFrame.BOMB,
    CardsConstants.CardSpriteFrame.FACE_LOCK: EffectsSpriteFrame.LOCK,
    CardsConstants.CardSpriteFrame.FACE_THIEF: EffectsSpriteFrame.THIEF,
}

const MAP_FACE_TO_ANIMATION = {
    CardsConstants.CardSpriteFrame.FACE_DOUBLE: &'expand_and_disappear_scale_40',
    CardsConstants.CardSpriteFrame.FACE_EYES: &'expand_and_disappear_scale_20',
    CardsConstants.CardSpriteFrame.FACE_ODDS: &'expand_and_disappear_scale_20',
    CardsConstants.CardSpriteFrame.FACE_EVENS: &'expand_and_disappear_scale_20',
    CardsConstants.CardSpriteFrame.FACE_TIME: &'expand_and_disappear_scale_20',
    CardsConstants.CardSpriteFrame.FACE_SHUFFLE: &'expand_and_disappear_scale_30',
    CardsConstants.CardSpriteFrame.FACE_BOMB: &'expand_and_disappear_scale_30',
    CardsConstants.CardSpriteFrame.FACE_LOCK: &'expand_and_disappear_scale_30',
    CardsConstants.CardSpriteFrame.FACE_THIEF: &'expand_and_disappear_scale_30',
}

const FACES_WITH_EFFECTS = [
    CardsConstants.CardSpriteFrame.FACE_DOUBLE,
    CardsConstants.CardSpriteFrame.FACE_EYES,
    CardsConstants.CardSpriteFrame.FACE_ODDS,
    CardsConstants.CardSpriteFrame.FACE_EVENS,
    CardsConstants.CardSpriteFrame.FACE_TIME,
    CardsConstants.CardSpriteFrame.FACE_SHUFFLE,
    CardsConstants.CardSpriteFrame.FACE_BOMB,
    CardsConstants.CardSpriteFrame.FACE_LOCK,
    CardsConstants.CardSpriteFrame.FACE_THIEF,
]



@export var effect_type: CardsConstants.CardSpriteFrame:
    set(value):
        effect_type = value
        configuration_updated.emit()

func _ready():
    if Engine.is_editor_hint():
        return
    
    if not FACES_WITH_EFFECTS.has(effect_type):
        queue_free()
    
    %AnimationPlayer.play(MAP_FACE_TO_ANIMATION[effect_type])
    await %AnimationPlayer.animation_finished

    queue_free()

func _on_configuration_updated() -> void:
    if FACES_WITH_EFFECTS.has(effect_type):
        %Sprite2D.visible = true
        %Sprite2D.frame = MAP_FACE_TO_EFFECT[effect_type]
    else:
        printerr('Set EffectDisappearAnimation with invalid card of index %d', effect_type)
        print_stack()
