class_name ChallengeClassicRushGameplayScreen extends ClassicGameplay

func _init() -> void:
    game_mode = GameplayConstants.Modes.CHALLENGE_CLASSIC_RUSH
    is_challenge_gameplay = true

func _ready() -> void:
    await super._ready()

func _virtual_is_challenge_completed() -> bool:
    return board.number_of_cards == total_matched_cards
