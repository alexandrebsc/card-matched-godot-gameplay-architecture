class_name Board extends Node2D

const h_separation = 64
const v_separation = 68

var __number_of_rows: int
var __number_of_columns: int = 1

var number_of_cards: int = 0:
    get = get_number_of_cards, set = set_number_of_cards

var __cards: Array = Array()
var cards: Array = Array(): ## Editing it doesn't have any effect inside or outside the class. If you want to edit the values, use the internal value instead __cards
    get(): return __cards.duplicate()

var __free_spaces_indexes: PackedInt32Array = PackedInt32Array()
var free_spaces_indexes: PackedInt32Array = PackedInt32Array(): ## Editing it doesn't have any effect inside or outside the class. If you want to edit the values, use the internal value instead __free_spaces_indexes
    get(): return __free_spaces_indexes.duplicate()

func _ready() -> void:
    get_tree().get_root().size_changed.connect(__adjust_columns_rows_and_scale)
    %VBoxContainer.add_theme_constant_override('separation', v_separation)

func get_number_of_cards() -> int:
    return number_of_cards

func set_number_of_cards(_number_of_cards: int) -> void:
    assert(_number_of_cards > 0, '_number_of_cards must be greater than 1')
    assert(number_of_cards == 0, 'board has already been initialized, its number of cards are immutable')
    number_of_cards = _number_of_cards
    __free_spaces_indexes = range(number_of_cards)
    __adjust_columns_rows_and_scale()

func __adjust_columns_rows_and_scale():
    var best_board: PossibleBoard = __get_best_possible_board()

    self.__number_of_rows = best_board.rows
    self.__number_of_columns = best_board.cols

    __update_h_box_containers()
    self.scale = Vector2(best_board.scale, best_board.scale)

func __get_best_possible_board() -> PossibleBoard:
    var possibles_boards: Array = __get_possibles_boards()
    var viewport_rect: Vector2 = get_viewport().get_visible_rect().size
    var height_scale: float = viewport_rect[1]/1280.0
    
    var available_viewport_rect := (
        viewport_rect - 
        Vector2(
            0, 
            (
                UpperGUI.RESERVED_VIEWPORT_RECT_HEIGHT + 
                LowerGUI.RESERVED_VIEWPORT_RECT_HEIGHT
            ) * height_scale
        )
    )

    var best_board: PossibleBoard
    var max_area_used: int =  0

    for board in possibles_boards:
        var board_scale = __get_possible_board_scale(board, available_viewport_rect)
        var card_area := int(board_scale * h_separation * v_separation)
        var area_used := card_area * number_of_cards

        if area_used > max_area_used:
            best_board = board
            best_board.scale = board_scale
            max_area_used = area_used

    return best_board

func __get_possibles_boards() -> Array:
    var possibles_boards = Array()
    possibles_boards.resize(number_of_cards)
    
    for i in range(1, number_of_cards + 1):
        var possible_board := PossibleBoard.new()
        possible_board.remaining = number_of_cards % i
        possible_board.rows = i if possible_board.remaining == 0 else i + 1
        
        @warning_ignore("integer_division")
        possible_board.cols = int(number_of_cards / i)

        possibles_boards[i-1] = possible_board
    
    return possibles_boards

func __get_possible_board_scale(possible_board: PossibleBoard, available_viewport_rect: Vector2) -> float:
    var scale_x := float(
        available_viewport_rect[0] /
        h_separation /
        possible_board.cols
    )

    var scale_y := float(
        available_viewport_rect[1] /
        v_separation /
        possible_board.rows
    )

    var x_scale_width: float = possible_board.cols * h_separation * scale_x
    var x_scale_height: float = possible_board.rows * v_separation * scale_x

    var y_scale_width: float = possible_board.cols * h_separation * scale_y
    var y_scale_height: float = possible_board.rows * v_separation * scale_y

    if(
        x_scale_width > available_viewport_rect[0] or
        x_scale_height > available_viewport_rect[1]
    ):
        scale_x = 0

    if(
        y_scale_width > available_viewport_rect[0] or
        y_scale_height > available_viewport_rect[1]
    ):
        scale_y = 0

    return max(scale_x, scale_y)

func __update_h_box_containers() -> void:
    __move_all_cards_to_card_holder()
    __delete_all_h_boxes()
    __add_new_h_boxes()
    __move_cards_to_h_boxes()

## Must be called after adding or removing cards from the board, to display cards order correctly
func update_cards_positions() -> void:
    __move_all_cards_to_card_holder()
    __move_cards_to_h_boxes()

    print_faces_by_index()

func __move_all_cards_to_card_holder() -> void:
    for container_child in %VBoxContainer.get_children():
        for child in container_child.get_children():
            if child is Card:
                container_child.remove_child(child)
                %CardHolder.add_child(child)

func __delete_all_h_boxes() -> void:
    for container_child in %VBoxContainer.get_children():
        if container_child is HBoxContainer:
            container_child.queue_free()
            %VBoxContainer.remove_child(container_child)

func __add_new_h_boxes() -> void:
    for row in range(__number_of_rows):
        var h_box = HBoxContainer.new()
        h_box.size_flags_horizontal = h_box.SIZE_SHRINK_CENTER
        h_box.add_theme_constant_override('separation', h_separation)
        %VBoxContainer.add_child(h_box)

func __move_cards_to_h_boxes() -> void:
    var ordered_cards: Array[Card]
    ordered_cards.resize(number_of_cards)

    for child in %CardHolder.get_children():
        if child is Card:
            %CardHolder.remove_child(child)
            ordered_cards[child.index] = child
    
    var card_index: int = 0
    for i in range(%VBoxContainer.get_child_count()):
        var child_container := %VBoxContainer.get_child(i)
        while child_container.get_child_count() < __number_of_columns:
            if card_index >= number_of_cards:
                break

            if ordered_cards[card_index] != null:
                child_container.add_child(ordered_cards[card_index])
                
            card_index += 1

func async_add_card(card: Card) -> void:
    assert(number_of_cards > 0, 'number_of_cards must be set before using the board')

    @warning_ignore("integer_division")
    var h_box := %VBoxContainer.get_child(floor(card.index/__number_of_columns))
    
    if h_box.get_child_count() < __number_of_columns:
        __free_spaces_indexes.remove_at(__free_spaces_indexes.find(card.index))
        __cards.append(card)
        h_box.add_child(card)
        await card._async_wait_animation()
    else:
        print_stack()
        printerr('Failed to add card to the board, no free space')
        print('card.index = ', card.index)
        print('h_box.get_child_count() = ', h_box.get_child_count())

func remove_card(card: Card) -> void:
    @warning_ignore("integer_division")
    var h_box := %VBoxContainer.get_child(floor(card.index/__number_of_columns))
    
    if h_box.is_ancestor_of(card):
        __free_spaces_indexes.append(card.index)
        __cards.erase(card)
        h_box.remove_child(card)
    else:
        print_stack()
        printerr('Failed to remove card from the board')
        print('card.index = ', card.index)
        print('card.owner.name = ', card.owner.name)
        print('h_box.get_child_count() = ', h_box.get_child_count())
        print('h_box.name = ', h_box.name)

# DEBUG function
func print_faces_by_index() -> void:
    if not GameplayScreen.DEBUG:
        return

    var ordered_childrend: Array
    for container_child in %VBoxContainer.get_children():
        for i in range(container_child.get_child_count()):
            ordered_childrend.append(container_child.get_child(i).face)
    
    print()
    for r in range(__number_of_rows):
        var row := Array()
        for c in range(__number_of_columns):
            var next_index: int = (r * __number_of_columns) + c
            
            if next_index >= ordered_childrend.size():
                break
            
            row.append(ordered_childrend[next_index])
        print(row)
