class_name GameplayCardsAnimations extends Node

@export var card_sprite_scene: PackedScene

func async_parallel_play_matched_cards_animation(cards_to_animate: Array) -> void:
    var rand_value := randi() % 4

    for card: Card in cards_to_animate:
        if card.animations_card.is_playing():
            await card.animations_card.animation_finished
    
    for card in cards_to_animate:
        card.async_play_matched_cards_animation(rand_value)

func async_play_move_to_lower_gui_animation(cards_to_move) -> void:
    var animations_tweens := Array()
    for card: Card in cards_to_move:
        var tween = __get_animated_movement_to_lower_gui(card)
        animations_tweens.append(tween)

    for tween: Tween in animations_tweens:
        if tween.is_running():
            await tween.finished

func __get_animated_movement_to_lower_gui(card: Card) -> Tween:
    card.turn_invisible()

    var gui_card := %LowerGUI.add_matched_card(card.face) as CardSprite
    gui_card.visibily = false

    var sprite := card_sprite_scene.instantiate() as CardSprite
    sprite.centralized_global_position = card.global_position
    sprite.sprite_frame = card.face
    
    add_child(sprite)

    var tween := create_tween()
    var durations := __get_calculated_movements_durations(sprite, gui_card)

    tween.tween_property(
            sprite, 
            'centralized_global_position', 
            %LowerGuiTop.global_position, 
            durations[0]
        ).set_ease(tween.EASE_IN)

    tween.tween_callback(
        __adjust_position_on_lower_gui.bind(sprite, gui_card, durations[1]) 
    )

    return tween

func __get_calculated_movements_durations(sprite: CardSprite, gui_card: CardSprite, total_duration: float = 0.6) -> Array:
    var first_distance := sprite.centralized_global_position.distance_to(%LowerGuiTop.global_position)
    var second_distance := sprite.centralized_global_position.distance_to(gui_card.centralized_global_position)
    var total_distance := first_distance + second_distance
    var first_duration := first_distance * total_duration / total_distance
    var second_duration := second_distance * total_duration / total_distance

    return [first_duration, second_duration]

func __adjust_position_on_lower_gui(sprite: CardSprite, gui_card: CardSprite, duration: float):
    sprite.play_placed_audio()
    var tween := create_tween()
    tween.tween_property(
            sprite, 
            'centralized_global_position', 
            gui_card.centralized_global_position, 
            duration,
        ).set_ease(tween.EASE_OUT)
    tween.tween_callback(sprite.queue_free)
    tween.tween_property(gui_card, 'visibily', true, 0)
