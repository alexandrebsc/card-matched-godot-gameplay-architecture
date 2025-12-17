class_name  RandomCardsPairsGenerator extends RefCounted

var faces_array: Array
var stack_size: int
var possible_normal_faces: Array
var forced_next: Array

func _init(number_of_cards: int, _stack_size: int = 0):
    possible_normal_faces = Array()
    
    if _stack_size < 0:
        stack_size = floor(number_of_cards / 2.0)
    else: 
        stack_size = _stack_size
    
    var board_total_number_of_pairs = ceil(number_of_cards / 2.0)
    self.faces_array = get_random_cards_pairs(board_total_number_of_pairs)
    self.faces_array.shuffle()

func get_next():
    if faces_array.size() < stack_size:
        faces_array.append_array(get_random_cards_pairs(1))
        self.faces_array.shuffle()
    
    return self.faces_array.pop_back()

func get_random_cards_pairs(number_of_pairs: int) -> Array:
    var random_faces := Array()
    
    for __ in range(number_of_pairs):
        if possible_normal_faces.size() <= 0:
            possible_normal_faces.append_array(CardsConstants.NORMAL_FACES_FRAMES)

        var random_face = possible_normal_faces.pick_random()        
        random_faces.append_array([random_face, random_face])
        
        possible_normal_faces.erase(random_face)
        
    return random_faces

func add_to_possible_faces(face: int):
    if not possible_normal_faces.has(face):
        possible_normal_faces.append(face)

func force_face_into_stack(face: int):
    faces_array.append(face)
    faces_array.shuffle()

func force_remove_face_from_stack(face: int):
    faces_array.erase(face)
