class_name FlyingCards extends CenterContainer

const SIZE_MULTIPLIER := 5.0

@export var random_card_sprite_scene: PackedScene
@export var scale_ratio: float = 1
@export var tween_speed: float = 20
@export var min_tilt_angle = 10
@export var max_tilt_angle = 20

var last_card_tilt_direction = 1
var size_used: int


func _ready() -> void:
    %HBoxContainer.add_theme_constant_override('separation', ceil(scale_ratio * CardsConstants.CARD_WIDHT))
    get_tree().get_root().size_changed.connect(add_cards_for_empty_spaces)
    add_cards_for_empty_spaces()
    animate_cards()

func add_cards_for_empty_spaces() -> void:
    size_used = %HBoxContainer.get_child_count() * %HBoxContainer.get_theme_constant('separation')
    var available_width := get_viewport().get_visible_rect().size[0]

    if available_width * SIZE_MULTIPLIER > size_used:
        var random_card_sprite := random_card_sprite_scene.instantiate() as RandomCardSprite
        random_card_sprite.min_tilt_angle = min_tilt_angle
        random_card_sprite.max_tilt_angle = max_tilt_angle
        random_card_sprite.scale_ratio = scale_ratio
        random_card_sprite.tilt_sign = last_card_tilt_direction * -1
        last_card_tilt_direction = random_card_sprite.tilt_sign
        %HBoxContainer.add_child(random_card_sprite)
        add_cards_for_empty_spaces()

func animate_cards() -> void:
    if tween_speed == 0:
        return

    var tween := create_tween()
    tween.set_loops()

    size_used = %HBoxContainer.get_child_count() * %HBoxContainer.get_theme_constant('separation')

    var tween_constant_speed: float = size_used / abs(tween_speed)
    var extreme_right_position = %PositionControler.position
    extreme_right_position.x = size_used/2.5

    var extreme_left_position = %PositionControler.position
    extreme_left_position.x = -size_used/2.5

    if tween_speed > 0:
        position = extreme_right_position
        tween.tween_property(%PositionControler, 'position', extreme_left_position, tween_constant_speed)
        tween.tween_property(%PositionControler, 'position', extreme_right_position, tween_constant_speed)
    elif tween_speed < 0:
        position = extreme_left_position
        tween.tween_property(%PositionControler, 'position', extreme_right_position, tween_constant_speed)
        tween.tween_property(%PositionControler, 'position', extreme_left_position, tween_constant_speed)
