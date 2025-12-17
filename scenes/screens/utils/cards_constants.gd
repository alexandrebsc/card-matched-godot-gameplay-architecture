class_name CardsConstants extends RefCounted

const CARD_WIDHT = 64

## Enum of all cards with its frame related number, considering the sprite sheet
enum CardSpriteFrame {
    FACE_1_HEARTHS = 0,
    FACE_1_DIAMONDS = 1,
    FACE_1_CLUBS = 2,
    FACE_1_SPADES = 3,
    FACE_2_HEARTHS = 4,
    FACE_2_DIAMONDS = 5,
    FACE_2_CLUBS = 6,
    FACE_2_SPADES = 7,
    FACE_3_HEARTHS = 8,
    FACE_3_DIAMONDS = 9,
    FACE_3_CLUBS = 10,
    FACE_3_SPADES = 11,
    FACE_4_HEARTHS = 12,
    FACE_4_DIAMONDS = 13,
    FACE_4_CLUBS = 14,
    FACE_4_SPADES = 15,
    FACE_5_HEARTHS = 16,
    FACE_5_DIAMONDS = 17,
    FACE_5_CLUBS = 18,
    FACE_5_SPADES = 19,
    FACE_6_HEARTHS = 20,
    FACE_6_DIAMONDS = 21,
    FACE_6_CLUBS = 22,
    FACE_6_SPADES = 23,
    FACE_7_HEARTHS = 24,
    FACE_7_DIAMONDS = 25,
    FACE_7_CLUBS = 26,
    FACE_7_SPADES = 27,
    FACE_8_HEARTHS = 28,
    FACE_8_DIAMONDS = 29,
    FACE_8_CLUBS = 30,
    FACE_8_SPADES = 31,
    FACE_9_HEARTHS = 32,
    FACE_9_DIAMONDS = 33,
    FACE_9_CLUBS = 34,
    FACE_9_SPADES = 35,
    FACE_10_HEARTHS = 36,
    FACE_10_DIAMONDS = 37,
    FACE_10_CLUBS = 38,
    FACE_10_SPADES = 39,
    FACE_J_HEARTHS = 40,
    FACE_J_DIAMONDS = 41,
    FACE_J_CLUBS = 42,
    FACE_J_SPADES = 43,
    FACE_Q_HEARTHS = 44,
    FACE_Q_DIAMONDS = 45,
    FACE_Q_CLUBS = 46,
    FACE_Q_SPADES = 47,
    FACE_K_HEARTHS = 48,
    FACE_K_DIAMONDS = 49,
    FACE_K_CLUBS = 50,
    FACE_K_SPADES = 51,
    FACE_DOUBLE = 52,
    FACE_EYES = 53,
    FACE_ODDS = 54,
    FACE_EVENS = 55,
    FACE_TIME = 56,
    FACE_JOKER = 57,
    FACE_RANDOM = 58,
    FACE_SHUFFLE = 59,
    FACE_BOMB = 60,
    FACE_LOCK = 61,
    FACE_THIEF = 62,
    BACK_LOCKED = 63,
    BACK_ODDS = 64,
    BACK_EVEN = 65,
    BACK = 66,
} 

const MAX_CARD_FRAME = 62

## Array of all cards that are normal
const NORMAL_FACES_FRAMES = [
    CardSpriteFrame.FACE_1_HEARTHS,
    CardSpriteFrame.FACE_1_DIAMONDS,
    CardSpriteFrame.FACE_1_CLUBS,
    CardSpriteFrame.FACE_1_SPADES,
    CardSpriteFrame.FACE_2_HEARTHS,
    CardSpriteFrame.FACE_2_DIAMONDS,
    CardSpriteFrame.FACE_2_CLUBS,
    CardSpriteFrame.FACE_2_SPADES,
    CardSpriteFrame.FACE_3_HEARTHS,
    CardSpriteFrame.FACE_3_DIAMONDS,
    CardSpriteFrame.FACE_3_CLUBS,
    CardSpriteFrame.FACE_3_SPADES,
    CardSpriteFrame.FACE_4_HEARTHS,
    CardSpriteFrame.FACE_4_DIAMONDS,
    CardSpriteFrame.FACE_4_CLUBS,
    CardSpriteFrame.FACE_4_SPADES,
    CardSpriteFrame.FACE_5_HEARTHS,
    CardSpriteFrame.FACE_5_DIAMONDS,
    CardSpriteFrame.FACE_5_CLUBS,
    CardSpriteFrame.FACE_5_SPADES,
    CardSpriteFrame.FACE_6_HEARTHS,
    CardSpriteFrame.FACE_6_DIAMONDS,
    CardSpriteFrame.FACE_6_CLUBS,
    CardSpriteFrame.FACE_6_SPADES,
    CardSpriteFrame.FACE_7_HEARTHS,
    CardSpriteFrame.FACE_7_DIAMONDS,
    CardSpriteFrame.FACE_7_CLUBS,
    CardSpriteFrame.FACE_7_SPADES,
    CardSpriteFrame.FACE_8_HEARTHS,
    CardSpriteFrame.FACE_8_DIAMONDS,
    CardSpriteFrame.FACE_8_CLUBS,
    CardSpriteFrame.FACE_8_SPADES,
    CardSpriteFrame.FACE_9_HEARTHS,
    CardSpriteFrame.FACE_9_DIAMONDS,
    CardSpriteFrame.FACE_9_CLUBS,
    CardSpriteFrame.FACE_9_SPADES,
    CardSpriteFrame.FACE_10_HEARTHS,
    CardSpriteFrame.FACE_10_DIAMONDS,
    CardSpriteFrame.FACE_10_CLUBS,
    CardSpriteFrame.FACE_10_SPADES,
    CardSpriteFrame.FACE_J_HEARTHS,
    CardSpriteFrame.FACE_J_DIAMONDS,
    CardSpriteFrame.FACE_J_CLUBS,
    CardSpriteFrame.FACE_J_SPADES,
    CardSpriteFrame.FACE_Q_HEARTHS,
    CardSpriteFrame.FACE_Q_DIAMONDS,
    CardSpriteFrame.FACE_Q_CLUBS,
    CardSpriteFrame.FACE_Q_SPADES,
    CardSpriteFrame.FACE_K_HEARTHS,
    CardSpriteFrame.FACE_K_DIAMONDS,
    CardSpriteFrame.FACE_K_CLUBS,
    CardSpriteFrame.FACE_K_SPADES,
]

## Array of all cards that are special
const SPECIAL_FACES_FRAMES = [
    CardSpriteFrame.FACE_DOUBLE,
    CardSpriteFrame.FACE_EYES,
    CardSpriteFrame.FACE_ODDS,
    CardSpriteFrame.FACE_EVENS,
    CardSpriteFrame.FACE_JOKER,
    CardSpriteFrame.FACE_RANDOM,
    CardSpriteFrame.FACE_SHUFFLE,
    CardSpriteFrame.FACE_BOMB,
    CardSpriteFrame.FACE_LOCK,
    CardSpriteFrame.FACE_THIEF,
    CardSpriteFrame.FACE_TIME,
]

## Array of all cards that are traps
const TRAPS_FACES_FRAMES = [
    CardSpriteFrame.FACE_SHUFFLE,
    CardSpriteFrame.FACE_BOMB,
    CardSpriteFrame.FACE_LOCK,
    CardSpriteFrame.FACE_THIEF,
]

## Array of all cards that are "random"
const RANDOM_FACES_FRAMES = [
    CardSpriteFrame.FACE_RANDOM,
    CardSpriteFrame.FACE_JOKER,
]

## Array of all special cards that works by itself. In other words, all cards that doesn't need to have a pair
const NO_PAIRS_FRAMES = [
    CardSpriteFrame.FACE_SHUFFLE,
    CardSpriteFrame.FACE_JOKER,
]

## Array of all special cards that MUST have a pair on the board. They shouldn't be alone on the board with its pair on the stack  
const MUST_HAVE_PAIR_ON_BOARD_FRAMES = [
    CardSpriteFrame.FACE_BOMB,
    CardSpriteFrame.FACE_TIME,
    CardSpriteFrame.FACE_LOCK,
]

## Array of all special cards allowed on random
const RANDOM_ALLOWED_SPECIAL_FACES_FRAMES = [
    CardSpriteFrame.FACE_DOUBLE,
    CardSpriteFrame.FACE_EYES,
    CardSpriteFrame.FACE_ODDS,
    CardSpriteFrame.FACE_EVENS,
    CardSpriteFrame.FACE_SHUFFLE,
]

static func get_card_numerial_value(face: int) -> int: ## Get the numerical value of a card. NOTE: not safe. Only works as intended if card is inned numerical
    return int(ceil((face + 1)/4.0))

static func is_numerical_face(face: int) -> bool:
    return (
        face >= CardSpriteFrame.FACE_1_HEARTHS
        and
        face <= CardSpriteFrame.FACE_10_SPADES
    )

static func is_royal_face(face: int) -> bool:
    return (
        face >= CardSpriteFrame.FACE_J_HEARTHS
        and
        face <= CardSpriteFrame.FACE_K_SPADES
    )

static func is_normal_deck_face(face: int) -> bool:
    return (
        is_numerical_face(face) or is_royal_face(face)
    )

static func is_even_face(face: int) -> bool:
    return (
        is_numerical_face(face) 
        and
        get_card_numerial_value(face) % 2 == 0
    )

static func is_odd_face(face: int) -> bool:
    return (
        is_numerical_face(face) 
        and
        get_card_numerial_value(face) % 2 == 1
    )

static func is_spades_face(face: int) -> bool:
    return (
        (is_numerical_face(face) or is_royal_face(face))
        and
        (face + 1) % 4 == 0 
    )

static func is_clubs_face(face: int) -> bool:
    return (
        (is_numerical_face(face) or is_royal_face(face))
        and
        (face + 1) % 4 == 3
    )

static func is_diamonds_face(face: int) -> bool:
    return (
        (is_numerical_face(face) or is_royal_face(face))
        and
        (face + 1) % 4 == 2
    )

static func is_hearths_face(face: int) -> bool:
    return (
        (is_numerical_face(face) or is_royal_face(face))
        and
        (face + 1) % 4 == 1
    )

