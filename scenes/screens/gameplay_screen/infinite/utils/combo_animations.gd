class_name ComboAnimations extends CenterContainer

const ANIMATION_DURATION = 1.5

@onready var combos = {
    PointsCalculator.Combos.EVENS_AND_ODDS_SEQUENCES: %Evens,
    PointsCalculator.Combos.SAME_SUIT_SEQUENCES: %Suits,
    PointsCalculator.Combos.SUM_TEN: %SumTen,
    PointsCalculator.Combos.NUMBER_SEQUENCES: %NumberSequence,
    PointsCalculator.Combos.ROYAL_FAMILY_MEMBERS: %RoyalFamily,
    PointsCalculator.Combos.SAME_NUMBER_PAIRS: %SameFace,
    PointsCalculator.Combos.BY_NUMBER_OF_PAIRS: %MultipleMatches,
}

func _ready() -> void:
    __make_all_insivible()

func display_combo_animations(combos_to_display: Array):
    print(combos_to_display)
    __make_all_insivible()
    for combo_id in combos_to_display:
        var combo = combos[combo_id]

        var tween = create_tween()
        tween.set_parallel()
        
        __reset_animation(combo)

        tween.tween_property(combo, 'modulate', Color(1,1,1,0), ANIMATION_DURATION)
        tween.tween_property(combo, 'font_size', 70, ANIMATION_DURATION)

func __reset_animation(combo: ComboLabel) -> void:
    combo.visible = true
    combo.modulate = Color(1,1,1,1)
    combo.font_size = 20

func __make_all_insivible():
    for combo_id in combos.keys():
        var combo = combos[combo_id]
        combo.visible = false