class_name ChallengeEveryMoveCountsGameplayScreen extends InifiniteGameplay

func _init() -> void:
    game_mode = GameplayConstants.Modes.CHALLENGE_EVERY_MOVE_COUNTS
    is_challenge_gameplay = true

func _ready() -> void:
    await super._ready()

func _virtual_is_challenge_completed() -> bool:
    return score >= score_goal