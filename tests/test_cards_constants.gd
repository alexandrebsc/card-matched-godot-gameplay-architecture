class_name TestCardsConstants extends RefCounted

func test():
    Test.execute_test(test_get_card_numerial_value)


func test_get_card_numerial_value():
    __test_get_card_numerial_value(CardsConstants.CardSpriteFrame.FACE_10_SPADES, 10)
    __test_get_card_numerial_value(CardsConstants.CardSpriteFrame.FACE_1_HEARTHS, 1)
    __test_get_card_numerial_value(CardsConstants.CardSpriteFrame.FACE_K_HEARTHS, 13)
    __test_get_card_numerial_value(CardsConstants.CardSpriteFrame.FACE_J_CLUBS, 11)
    __test_get_card_numerial_value(CardsConstants.CardSpriteFrame.FACE_Q_DIAMONDS, 12)
    __test_get_card_numerial_value(CardsConstants.CardSpriteFrame.FACE_1_DIAMONDS, 1)
    __test_get_card_numerial_value(CardsConstants.CardSpriteFrame.FACE_2_CLUBS, 2)
    __test_get_card_numerial_value(CardsConstants.CardSpriteFrame.FACE_3_HEARTHS, 3)

func __test_get_card_numerial_value(face: int, expected: int):
    Test.test_assert(CardsConstants.get_card_numerial_value(face) == expected)