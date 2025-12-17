class_name SpecialRandomCardsPairsGenerator extends RandomCardsPairsGenerator

var possible_special_faces: Array
var special_card_prob: float
var special_faces_frames: Array = CardsConstants.SPECIAL_FACES_FRAMES

func _init(number_of_cards: int, _special_card_prob: float, _stack_size: int = -1, _special_faces_frames = null): ## _special_card_prob: is the probability of returning a special card
    assert(_special_card_prob > 0 and _special_card_prob < 100, '`_special_card_prob` param must be between 0 and 100.') 
    
    possible_special_faces = Array()
    special_card_prob = _special_card_prob
    if _special_faces_frames != null:
        special_faces_frames = _special_faces_frames

    super._init(number_of_cards, _stack_size)

func get_random_cards_pairs(number_of_pairs: int) -> Array:
    var random_faces := Array()
    
    for __ in range(number_of_pairs):
        if possible_normal_faces.size() <= 0:
            possible_normal_faces.append_array(CardsConstants.NORMAL_FACES_FRAMES)
        if possible_special_faces.size() <= 0:
            possible_special_faces.append_array(special_faces_frames)
            
        var random_face
        
        if randi() % 100 < special_card_prob:
            random_face = possible_special_faces.pick_random()
            possible_special_faces.erase(random_face)
        else:
            random_face = possible_normal_faces.pick_random()
            possible_normal_faces.erase(random_face)
        
        random_faces.append_array([random_face, random_face])
        
    return random_faces

func add_to_possible_faces(face: int):
    if CardsConstants.SPECIAL_FACES_FRAMES.has(face):
        if not possible_special_faces.has(face):
            possible_special_faces.append(face)
    else:
        if not possible_normal_faces.has(face):
            possible_normal_faces.append(face)

