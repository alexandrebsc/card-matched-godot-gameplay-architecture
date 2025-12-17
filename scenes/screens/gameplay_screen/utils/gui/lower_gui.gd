class_name LowerGUI extends Control

signal no_moves_left
signal pause
signal resume

const RESERVED_VIEWPORT_RECT_HEIGHT = 150
const CardWithProgressEffect = [
    CardsConstants.CardSpriteFrame.FACE_DOUBLE,
    CardsConstants.CardSpriteFrame.FACE_BOMB,
    CardsConstants.CardSpriteFrame.FACE_TIME,
    CardsConstants.CardSpriteFrame.FACE_EVENS,
    CardsConstants.CardSpriteFrame.FACE_ODDS,
]

@onready var PROGRESS_EFFECTS_MAP = {
    CardsConstants.CardSpriteFrame.FACE_DOUBLE: %Effect2X,
    CardsConstants.CardSpriteFrame.FACE_BOMB: %EffectBomb,
    CardsConstants.CardSpriteFrame.FACE_TIME: %EffectTime,
    CardsConstants.CardSpriteFrame.FACE_EVENS: %EffectEven,
    CardsConstants.CardSpriteFrame.FACE_ODDS: %EffectOdd,
}

@export var card_sprite_scene: PackedScene

@export var max_moves: int = -1:
    set(value):
        max_moves = value
        __update_moves_display()
        if value >= 0:
            __set_moves(max_moves)

@onready var CENTER_RESERVED_SIZE = %CenterContainer.size.x + %CenterContour.width
@onready var moves_made = 0

func _ready() -> void:
    __link_progess_effects_signals()
    __update_moves_display()
    __adjust_columns()
    
    get_tree().get_root().size_changed.connect(__adjust_columns)

func __link_progess_effects_signals():
    for child in %RightFlowContainer.get_children():
        if child is ProgressEffect:
            if not pause.is_connected(child._on_pause):
                pause.connect(child._on_pause)
            if not resume.is_connected(child._on_resume):
                resume.connect(child._on_resume)

func __adjust_columns():
    var available_x := get_viewport().get_visible_rect().size[0]/ 2
    available_x -= CENTER_RESERVED_SIZE / 2.0

    __adjust_right_grid(available_x)
    __adjust_left_grid(available_x)

func __adjust_right_grid(available_x: float) -> void:
    %RightFlowContainer.custom_minimum_size.x = available_x

    var number_of_visible_childs: int = 0
    var total_leght_used: int = 0
    for child: ProgressEffect in %RightFlowContainer.get_children():
        if child.visible:
            number_of_visible_childs += 1
            total_leght_used += child.get_lenght_occupied()
    
    if number_of_visible_childs <= 0:
        return

    if total_leght_used <= %RightFlowContainer.custom_minimum_size.x:
        %RightContainer.add_theme_constant_override('margin_top', 60)
        var h_separation: int = %RightFlowContainer.custom_minimum_size.x - total_leght_used
        @warning_ignore("integer_division")
        h_separation = h_separation/number_of_visible_childs
        %RightFlowContainer.add_theme_constant_override('h_separation', h_separation)
    else:
        %RightContainer.add_theme_constant_override('margin_top', 0)
        %RightFlowContainer.add_theme_constant_override('h_separation', 0)

func __adjust_left_grid(available_x: float) -> void:
    const MAX_H_SEPARATION = 48.0
    const MIN_H_SEPARATION = 8.0

    var left_available_x = available_x - %LeftContainer.get_theme_constant('margin_right')
    %LeftGrid.columns = floor(left_available_x / MAX_H_SEPARATION)

    var childs_in_a_row = ceil(%LeftGrid.get_child_count()/2.0)
    if %LeftGrid.columns < childs_in_a_row:        
        var h_separation = min(floor(left_available_x / childs_in_a_row), MAX_H_SEPARATION)
        %LeftGrid.add_theme_constant_override('h_separation', h_separation)
        %LeftGrid.columns = floor(left_available_x / h_separation)

        if h_separation <= MIN_H_SEPARATION:
            for i in range(1,-1,-1):
                var exceed_sprite_scene = %LeftGrid.get_child(i)
                %LeftGrid.remove_child(exceed_sprite_scene)
                %ExceedSprites.add_child(exceed_sprite_scene)

            __adjust_columns()

func __update_moves_display() -> void:
    %MovesValueLabel.label_settings.font_color = Color.WHITE
    %MovesTextLabel.label_settings.font_color = Color.WHITE
    
    if max_moves < 0:
        %MovesValueLabel.text = '∞' 

func decrease_moves_by_one() -> void:
    moves_made += 1

    if max_moves > 0:
        __set_moves(get_moves_left())

func get_moves_left() -> int:
    var moves_left: int = max_moves - moves_made
    if moves_left <= 0:
        no_moves_left.emit()
    return moves_left

func get_done_matched_cards_frames() -> PackedInt32Array:
    var matched_cards_frames := PackedInt32Array()

    for card_sprite: CardSprite in %LeftGrid.get_children():
        matched_cards_frames.append(card_sprite.get_sprite_frame())

    for card_sprite: CardSprite in %ExceedSprites.get_children():
        matched_cards_frames.append(card_sprite.get_sprite_frame())

    return matched_cards_frames

func __set_moves(value: int):
    %MovesValueLabel.text = "%02d" % value

    if value <= max_moves * 0.1:
        %MovesValueLabel.label_settings.font_color = Constants.COLOR_RED
        %MovesTextLabel.label_settings.font_color = Constants.COLOR_RED
    else:
        %MovesValueLabel.label_settings.font_color = Color.WHITE
        %MovesTextLabel.label_settings.font_color = Color.WHITE

func add_matched_card(card_sprite_face) -> CardSprite:
    var sprite := card_sprite_scene.instantiate() as CardSprite
    sprite.sprite_frame = card_sprite_face
    %LeftGrid.add_child(sprite)
    __adjust_columns()
    return sprite

func display_effect_progress(face: int, duration: float) -> void:
    if not CardWithProgressEffect.has(face):
        print_stack()
        printerr("Card %d doesn't have a progress effect" % face)
        return

    var effect: ProgressEffect = PROGRESS_EFFECTS_MAP[face]
    effect.display_effect_progress(duration, __adjust_columns)

func stop_display_effect_progress(face: int) -> void:
    if not CardWithProgressEffect.has(face):
        print_stack()
        printerr("Card %d doesn't have a progress effect" % face)
        return
    
    var effect: ProgressEffect = PROGRESS_EFFECTS_MAP[face]
    effect.stop_display_effect_progress()

func _on_gameplay_screen_pause() -> void:
    pause.emit()

func _on_gameplay_screen_resume() -> void:
    resume.emit()
