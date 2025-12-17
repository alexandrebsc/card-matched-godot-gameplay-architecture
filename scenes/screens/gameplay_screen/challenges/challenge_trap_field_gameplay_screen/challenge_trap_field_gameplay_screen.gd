class_name ChallengeTrapFieldGameplayScreen extends InifiniteGameplay

var timer_node: Timer

func _init() -> void:
    game_mode = GameplayConstants.Modes.CHALLENGE_TRAP_FIELD
    is_challenge_gameplay = true

func _ready() -> void:
    card_pair_generator = SpecialRandomCardsPairsGenerator.new(board_number_of_cards, 30, -1, CardsConstants.TRAPS_FACES_FRAMES)
    await super._ready()

func _virtual_is_challenge_completed() -> bool:
    return score >= score_goal