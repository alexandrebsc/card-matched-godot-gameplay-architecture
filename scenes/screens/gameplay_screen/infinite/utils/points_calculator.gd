class_name PointsCalculator extends RefCounted

enum Combos {
    EVENS_AND_ODDS_SEQUENCES,
    SAME_SUIT_SEQUENCES,
    SUM_TEN,
    NUMBER_SEQUENCES,
    ROYAL_FAMILY_MEMBERS,
    SAME_NUMBER_PAIRS,
    BY_NUMBER_OF_PAIRS,
}

var multiplier: int = 1
var combos_activated: Array = []

func get_points_and_combos(cards_pairs: Array) -> Array:
    combos_activated = []
    var faces := __cards_pairs_to_single_card_face(cards_pairs)
    
    var total_points: int = faces.size() * 2
    total_points += __get_points_evens_and_odds_sequences(faces.duplicate())
    total_points += __get_points_same_suit_sequences(faces.duplicate())
    total_points += __get_points_sum_ten(faces.duplicate())
    total_points += __get_points_number_sequences(faces.duplicate())
    total_points += __get_points_royal_family_members(faces.duplicate())
    total_points += __get_points_same_number_pairs(faces.duplicate())
    total_points += __get_points_by_number_of_pairs(faces.duplicate())

    for combo in combos_activated:
        TutorialsSaveData.add_to_pending_combo_tutorials(combo)

    return [total_points * multiplier, combos_activated]

func __cards_pairs_to_single_card_face(cards: Array) -> PackedInt32Array:
    var summarized_array := Array()
    
    @warning_ignore("integer_division")
    for i in range(cards.size()/2):
        summarized_array.append(cards[i*2].face)
    
    return summarized_array

func __get_points_evens_and_odds_sequences(faces: PackedInt32Array) -> int:
    var first_of_sequence := true
    var last_was_even := false
    var last_was_odd := false

    var total := 0

    for face in faces:
        if CardsConstants.is_even_face(face):
            if last_was_even:
                total += 2 if first_of_sequence else 1
                first_of_sequence = false
            else:
                first_of_sequence = true
            last_was_even = true
        else:
            last_was_even = false 
        
        if CardsConstants.is_odd_face(face):
            if last_was_odd:
                total += 2 if first_of_sequence else 1
                first_of_sequence = false
            else:
                first_of_sequence = true
            last_was_odd = true
        else:
            last_was_odd = false
    
    if total > 0:
        combos_activated.append(Combos.EVENS_AND_ODDS_SEQUENCES)
        print('evens_and_odds_sequences: + %02d' % total)
    return total

func __get_points_same_suit_sequences(faces: PackedInt32Array) -> int:
    var last_was_spades := false
    var last_was_clubs := false
    var last_was_hearth := false
    var last_was_diamonds := false

    var total := 0

    for face in faces:
        if CardsConstants.is_spades_face(face):
            if last_was_spades:
                total += 2
            last_was_spades = true
        else:
            last_was_spades = false 

        if CardsConstants.is_clubs_face(face):
            if last_was_clubs:
                total += 2
            last_was_clubs = true
        else:
            last_was_clubs = false 

        if CardsConstants.is_hearths_face(face):
            if last_was_hearth:
                total += 2
            last_was_hearth = true
        else:
            last_was_hearth = false 

        if CardsConstants.is_diamonds_face(face):
            if last_was_diamonds:
                total += 2
            last_was_diamonds = true
        else:
            last_was_diamonds = false 
        
    if total > 0:
        combos_activated.append(Combos.SAME_SUIT_SEQUENCES)
        print('suit_sequences: + %02d' % total)
    return total

func __get_points_sum_ten(faces: PackedInt32Array) -> int:
    var number_of_numericals := 0
    var sum := 0

    for face in faces:
        if CardsConstants.is_numerical_face(face):
            sum += CardsConstants.get_card_numerial_value(face)
            number_of_numericals += 1

    if number_of_numericals <= 1:
        return 0
    
    var total:int = floor(sum/10.0)
    
    if total > 0:
        combos_activated.append(Combos.SUM_TEN)
        print('sum_ten: + %02d' % total)
    
    return total

func __get_points_number_sequences(faces: PackedInt32Array) -> int:
    var descending_sequence_count := 0
    var ascending_sequence_count := 0
    var last_num := -1
    var total := 0
    
    faces.append(-1) # forcing verification on the last actual element

    for face in faces:
        var num := CardsConstants.get_card_numerial_value(face)

        if num - 1 == last_num and CardsConstants.is_normal_deck_face(face):
            ascending_sequence_count += 1
        else:
            if ascending_sequence_count > 0:
                total += ascending_sequence_count * 2
            ascending_sequence_count = 0

        if num + 1 == last_num and CardsConstants.is_normal_deck_face(face):
            descending_sequence_count += 1
        else:
            if descending_sequence_count > 0:
                total += descending_sequence_count * 2
            descending_sequence_count = 0
        
        last_num = num
    
    if total > 0:
        combos_activated.append(Combos.NUMBER_SEQUENCES)
        print('number_sequences: + %02d' % total)

    return total

func __get_points_royal_family_members(faces: PackedInt32Array) -> int:
    var royal_family_members_found := PackedByteArray()
    royal_family_members_found.resize(3)
    royal_family_members_found.fill(0)

    for face in faces:
        var num := CardsConstants.get_card_numerial_value(face)

        if CardsConstants.is_royal_face(face):
            royal_family_members_found[num-11] = 1
    
    var sum_non_null := 0
    for value in royal_family_members_found:
        sum_non_null += 1 if value else 0

    if sum_non_null == 2:
        combos_activated.append(Combos.ROYAL_FAMILY_MEMBERS)
        print('royal_family_members: + %02d' % 2)
        return 2
    if sum_non_null == 3:
        combos_activated.append(Combos.ROYAL_FAMILY_MEMBERS)
        print('royal_family_members: + %02d' % 6)
        return 6

    return 0

func __get_points_same_number_pairs(faces: PackedInt32Array) -> int:
    var royal_family_members_found := PackedInt32Array()
    royal_family_members_found.resize(13)
    royal_family_members_found.fill(0)

    for face in faces:
        var num := CardsConstants.get_card_numerial_value(face)

        if CardsConstants.is_normal_deck_face(face):
            royal_family_members_found[num-1] += 1
    
    var total := 0
    for value in royal_family_members_found:
        if value > 1:
            total += (value-1) * 2

    if total > 0:
        combos_activated.append(Combos.SAME_NUMBER_PAIRS)
        print('same_number_pairs: + %02d' % total)

    return total

func __get_points_by_number_of_pairs(faces: PackedInt32Array) -> int:
    if faces.size() <= 1:
        return 0

    var points_by_pair := faces.size() * 0.5
    var total := int(points_by_pair * (faces.size()-1))

    if total > 0:
        combos_activated.append(Combos.BY_NUMBER_OF_PAIRS)
        print('number_of_pairs: + %02d' % total)

    return total
