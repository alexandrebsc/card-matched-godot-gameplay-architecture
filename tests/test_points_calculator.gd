class_name TestPointsCalculator extends RefCounted

var points_calculator: PointsCalculator

func _init() -> void:
    points_calculator = PointsCalculator.new()

func test() -> void:
    Test.execute_test(test_get_points_evens_and_odds_sequences)
    Test.execute_test(test_get_points_same_suit_sequences)
    Test.execute_test(test_get_points_sum_ten)
    Test.execute_test(test_get_points_number_sequences)
    Test.execute_test(test_get_points_royal_family_members)
    Test.execute_test(test_get_points_same_number_pairs)
    Test.execute_test(test_get_points_by_number_of_pairs)

func test_get_points_evens_and_odds_sequences():
    __test_get_points_evens_and_odds_sequences([
        CardsConstants.CardSpriteFrame.FACE_10_CLUBS,
        CardsConstants.CardSpriteFrame.FACE_10_DIAMONDS,
    ], 2)

    __test_get_points_evens_and_odds_sequences([
        CardsConstants.CardSpriteFrame.FACE_10_CLUBS,
        CardsConstants.CardSpriteFrame.FACE_9_DIAMONDS,
        CardsConstants.CardSpriteFrame.FACE_K_DIAMONDS,
        CardsConstants.CardSpriteFrame.FACE_Q_DIAMONDS,
    ], 0)

    __test_get_points_evens_and_odds_sequences([
        CardsConstants.CardSpriteFrame.FACE_10_CLUBS,
        CardsConstants.CardSpriteFrame.FACE_8_CLUBS,
        CardsConstants.CardSpriteFrame.FACE_9_DIAMONDS,
        CardsConstants.CardSpriteFrame.FACE_10_CLUBS,
        CardsConstants.CardSpriteFrame.FACE_8_CLUBS,
    ], 4)

    __test_get_points_evens_and_odds_sequences([
        CardsConstants.CardSpriteFrame.FACE_10_CLUBS,
        CardsConstants.CardSpriteFrame.FACE_7_CLUBS,
        CardsConstants.CardSpriteFrame.FACE_9_DIAMONDS,
        CardsConstants.CardSpriteFrame.FACE_10_CLUBS,
        CardsConstants.CardSpriteFrame.FACE_8_CLUBS,
    ], 4)

func __test_get_points_evens_and_odds_sequences(faces: Array, expected_result: int):
    Test.test_assert_equal(points_calculator.__get_points_evens_and_odds_sequences(faces), expected_result)

func test_get_points_same_suit_sequences():
    __test_get_points_same_suit_sequences(
        [
            CardsConstants.CardSpriteFrame.FACE_10_DIAMONDS,
            CardsConstants.CardSpriteFrame.FACE_K_DIAMONDS,
        ], 2)
    
    __test_get_points_same_suit_sequences(
        [
            CardsConstants.CardSpriteFrame.FACE_1_CLUBS,
            CardsConstants.CardSpriteFrame.FACE_J_CLUBS,
            CardsConstants.CardSpriteFrame.FACE_10_CLUBS,
            CardsConstants.CardSpriteFrame.FACE_K_CLUBS,
        ], 6)
    
    __test_get_points_same_suit_sequences(
        [
            CardsConstants.CardSpriteFrame.FACE_1_CLUBS,
            CardsConstants.CardSpriteFrame.FACE_J_HEARTHS,
            CardsConstants.CardSpriteFrame.FACE_10_CLUBS,
            CardsConstants.CardSpriteFrame.FACE_K_HEARTHS,
        ], 0)
    
    __test_get_points_same_suit_sequences(
        [
            CardsConstants.CardSpriteFrame.FACE_1_CLUBS,
            CardsConstants.CardSpriteFrame.FACE_J_HEARTHS,
            CardsConstants.CardSpriteFrame.FACE_10_HEARTHS,
            CardsConstants.CardSpriteFrame.FACE_K_HEARTHS,
            CardsConstants.CardSpriteFrame.FACE_1_CLUBS,
        ], 4)

func __test_get_points_same_suit_sequences(faces: Array, expected_result: int):
    Test.test_assert_equal(points_calculator.__get_points_same_suit_sequences(faces), expected_result)

func test_get_points_sum_ten():
    __test_get_points_sum_ten(
        [
            CardsConstants.CardSpriteFrame.FACE_10_DIAMONDS,
            CardsConstants.CardSpriteFrame.FACE_K_DIAMONDS,
        ], 0)
    
    __test_get_points_sum_ten(
        [
            CardsConstants.CardSpriteFrame.FACE_10_DIAMONDS,
            CardsConstants.CardSpriteFrame.FACE_10_HEARTHS,
            CardsConstants.CardSpriteFrame.FACE_K_DIAMONDS,
        ], 2)

    __test_get_points_sum_ten(
        [
            CardsConstants.CardSpriteFrame.FACE_2_DIAMONDS,
            CardsConstants.CardSpriteFrame.FACE_8_HEARTHS,
            CardsConstants.CardSpriteFrame.FACE_1_DIAMONDS,
        ], 1)

    __test_get_points_sum_ten(
        [
            CardsConstants.CardSpriteFrame.FACE_9_DIAMONDS,
            CardsConstants.CardSpriteFrame.FACE_9_HEARTHS,
            CardsConstants.CardSpriteFrame.FACE_5_DIAMONDS,
            CardsConstants.CardSpriteFrame.FACE_1_HEARTHS,
        ], 2)

    __test_get_points_sum_ten(
        [
            CardsConstants.CardSpriteFrame.FACE_2_DIAMONDS,
            CardsConstants.CardSpriteFrame.FACE_3_HEARTHS,
            CardsConstants.CardSpriteFrame.FACE_3_DIAMONDS,
            CardsConstants.CardSpriteFrame.FACE_1_HEARTHS,
        ], 0)

func __test_get_points_sum_ten(faces: Array, expected_result: int):
    Test.test_assert_equal(points_calculator.__get_points_sum_ten(faces), expected_result)

func test_get_points_number_sequences():
    __test_get_points_number_sequences(
        [
            CardsConstants.CardSpriteFrame.FACE_10_DIAMONDS,
            CardsConstants.CardSpriteFrame.FACE_K_DIAMONDS,
        ], 0)
    
    __test_get_points_number_sequences(
        [
            CardsConstants.CardSpriteFrame.FACE_10_DIAMONDS,
            CardsConstants.CardSpriteFrame.FACE_J_SPADES,
            CardsConstants.CardSpriteFrame.FACE_K_HEARTHS,
        ], 2)

    __test_get_points_number_sequences(
        [
            CardsConstants.CardSpriteFrame.FACE_1_DIAMONDS,
            CardsConstants.CardSpriteFrame.FACE_2_CLUBS,
            CardsConstants.CardSpriteFrame.FACE_3_HEARTHS,
        ], 4)
    
    __test_get_points_number_sequences(
        [
            CardsConstants.CardSpriteFrame.FACE_2_DIAMONDS,
            CardsConstants.CardSpriteFrame.FACE_1_DIAMONDS,
            CardsConstants.CardSpriteFrame.FACE_2_CLUBS,
            CardsConstants.CardSpriteFrame.FACE_3_HEARTHS,
        ], 6)

func __test_get_points_number_sequences(faces: Array, expected_result: int):
    Test.test_assert_equal(points_calculator.__get_points_number_sequences(faces), expected_result)

func test_get_points_royal_family_members():
    __test_get_points_royal_family_members(
        [
            CardsConstants.CardSpriteFrame.FACE_10_DIAMONDS,
            CardsConstants.CardSpriteFrame.FACE_K_DIAMONDS,
        ], 0)
    
    __test_get_points_royal_family_members(
        [
            CardsConstants.CardSpriteFrame.FACE_10_DIAMONDS,
            CardsConstants.CardSpriteFrame.FACE_J_SPADES,
            CardsConstants.CardSpriteFrame.FACE_K_HEARTHS,
        ], 2)
    
    __test_get_points_royal_family_members(
        [
            CardsConstants.CardSpriteFrame.FACE_Q_HEARTHS,
            CardsConstants.CardSpriteFrame.FACE_10_DIAMONDS,
            CardsConstants.CardSpriteFrame.FACE_J_SPADES,
            CardsConstants.CardSpriteFrame.FACE_K_HEARTHS,
        ], 6)
    
    __test_get_points_royal_family_members(
        [
            CardsConstants.CardSpriteFrame.FACE_Q_HEARTHS,
            CardsConstants.CardSpriteFrame.FACE_J_SPADES,
            CardsConstants.CardSpriteFrame.FACE_K_HEARTHS,
            CardsConstants.CardSpriteFrame.FACE_Q_CLUBS,
            CardsConstants.CardSpriteFrame.FACE_J_CLUBS,
            CardsConstants.CardSpriteFrame.FACE_K_CLUBS,
        ], 6)

func __test_get_points_royal_family_members(faces: Array, expected_result: int):
    Test.test_assert_equal(points_calculator.__get_points_royal_family_members(faces), expected_result)

func test_get_points_same_number_pairs():
    __test_get_points_same_number_pairs(
        [
            CardsConstants.CardSpriteFrame.FACE_10_DIAMONDS,
            CardsConstants.CardSpriteFrame.FACE_K_DIAMONDS,
        ], 0)
    
    __test_get_points_same_number_pairs(
        [
            CardsConstants.CardSpriteFrame.FACE_10_DIAMONDS,
            CardsConstants.CardSpriteFrame.FACE_10_HEARTHS,
        ], 2)
    
    __test_get_points_same_number_pairs(
        [
            CardsConstants.CardSpriteFrame.FACE_10_DIAMONDS,
            CardsConstants.CardSpriteFrame.FACE_1_HEARTHS,
            CardsConstants.CardSpriteFrame.FACE_10_HEARTHS,
            CardsConstants.CardSpriteFrame.FACE_10_CLUBS,
        ], 4)

    __test_get_points_same_number_pairs(
        [
            CardsConstants.CardSpriteFrame.FACE_10_DIAMONDS,
            CardsConstants.CardSpriteFrame.FACE_10_HEARTHS,
            CardsConstants.CardSpriteFrame.FACE_10_HEARTHS,
            CardsConstants.CardSpriteFrame.FACE_10_CLUBS,
        ], 6)

    __test_get_points_same_number_pairs(
        [
            CardsConstants.CardSpriteFrame.FACE_1_DIAMONDS,
            CardsConstants.CardSpriteFrame.FACE_1_HEARTHS,
            CardsConstants.CardSpriteFrame.FACE_10_HEARTHS,
            CardsConstants.CardSpriteFrame.FACE_10_CLUBS,
        ], 4)

func __test_get_points_same_number_pairs(faces: Array, expected_result: int):
    Test.test_assert_equal(points_calculator.__get_points_same_number_pairs(faces), expected_result)

func test_get_points_by_number_of_pairs():
    __test_get_points_by_number_of_pairs(
        [
            CardsConstants.CardSpriteFrame.FACE_10_DIAMONDS,
        ], 0)

    __test_get_points_by_number_of_pairs(
        [
            CardsConstants.CardSpriteFrame.FACE_10_DIAMONDS,
            CardsConstants.CardSpriteFrame.FACE_K_DIAMONDS,
        ], 1)
    
    __test_get_points_by_number_of_pairs(
        [
            CardsConstants.CardSpriteFrame.FACE_10_DIAMONDS,
            CardsConstants.CardSpriteFrame.FACE_K_DIAMONDS,
            CardsConstants.CardSpriteFrame.FACE_K_DIAMONDS,
        ], 3)

    __test_get_points_by_number_of_pairs(
        [
            CardsConstants.CardSpriteFrame.FACE_10_DIAMONDS,
            CardsConstants.CardSpriteFrame.FACE_K_DIAMONDS,
            CardsConstants.CardSpriteFrame.FACE_K_DIAMONDS,
            CardsConstants.CardSpriteFrame.FACE_K_DIAMONDS,
        ], 6)

func __test_get_points_by_number_of_pairs(faces: Array, expected_result: int):
    Test.test_assert_equal(points_calculator.__get_points_by_number_of_pairs(faces), expected_result)