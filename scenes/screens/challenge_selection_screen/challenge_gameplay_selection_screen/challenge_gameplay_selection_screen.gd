@tool

class_name ChallengeGameplaySelectionScreen extends Screen

signal configuration_updated

@export var challenge_level: ChallengeConstants.ChallengeLevel:
    set(value):
        challenge_level = value
        configuration_updated.emit()

@onready var map_challenges_to_buttons: Dictionary = {
    GameplayConstants.Modes.CHALLENGE_REMEMBER_IT_ALL: %RememberItAllButton,
    GameplayConstants.Modes.CHALLENGE_CLASSIC_RUSH: %ClassicRushButton,
    GameplayConstants.Modes.CHALLENGE_EVERY_MOVE_COUNTS: %EveryMoveCountsButton,
    GameplayConstants.Modes.CHALLENGE_SHUFFLE_CAOS: %ShuffleCaosButton,
    GameplayConstants.Modes.CHALLENGE_TRAP_FIELD: %TrapFieldButton,
    GameplayConstants.Modes.CHALLENGE_ULTIMATE_MATCH: %UltimateMatchButton,
}

func _ready() -> void:
    __disable_all_buttons()
    _enable_buttons_for_unlocked_challenges()

func __disable_all_buttons() -> void:
    for button: Button in map_challenges_to_buttons.values():
        button.disabled = true

func _enable_buttons_for_unlocked_challenges() -> void:
    var unlocked_challenges := ChallengesSaveData.get_current_unlocked_challenges_for_given_crown(challenge_level)
    
    for challenge in unlocked_challenges:
        var challenge_button: Button = map_challenges_to_buttons[challenge]
        challenge_button.disabled = false

func _on_configuration_updated() -> void:
    %Crown.crown_type = challenge_level
    %ChallengeTypeStripeLabel.text = ChallengeConstants.MAP_CHALLENGES_TITLE[challenge_level]

func _on_play_next_button_pressed() -> void:
    GlobalAudio.play_normal_click()
    __request_change_screen_to_gameplay_challenge(
        ChallengesSaveData.get_current_unlocked_challenges_for_given_crown(challenge_level)[-1]
    )

func _on_back_button_pressed() -> void:
    GlobalAudio.play_back_click()
    var new_screen = GlobalPreloaded.screens[Paths.CHALLENGES_LEVEL_SELECTION_SCENE_PATH].instantiate()
    requested_change_screen.emit(new_screen)

func _on_ultimate_match_button_pressed() -> void:
    GlobalAudio.play_normal_click()
    __request_change_screen_to_gameplay_challenge(GameplayConstants.Modes.CHALLENGE_ULTIMATE_MATCH)

func _on_trap_field_button_pressed() -> void:
    GlobalAudio.play_normal_click()
    __request_change_screen_to_gameplay_challenge(GameplayConstants.Modes.CHALLENGE_TRAP_FIELD)

func _on_shuffle_caos_button_pressed() -> void:
    GlobalAudio.play_normal_click()
    __request_change_screen_to_gameplay_challenge(GameplayConstants.Modes.CHALLENGE_SHUFFLE_CAOS)

func _on_remember_it_all_button_pressed() -> void:
    GlobalAudio.play_normal_click()
    __request_change_screen_to_gameplay_challenge(GameplayConstants.Modes.CHALLENGE_REMEMBER_IT_ALL)

func _on_every_move_counts_button_pressed() -> void:
    GlobalAudio.play_normal_click()
    __request_change_screen_to_gameplay_challenge(GameplayConstants.Modes.CHALLENGE_EVERY_MOVE_COUNTS)

func _on_classic_rush_button_pressed() -> void:
    GlobalAudio.play_normal_click()
    __request_change_screen_to_gameplay_challenge(GameplayConstants.Modes.CHALLENGE_CLASSIC_RUSH)

func __request_change_screen_to_gameplay_challenge(gameplay_challenge: GameplayConstants.Modes):
    var new_screen := get_challenge_gameplay_screen(challenge_level, gameplay_challenge)
    requested_change_screen.emit(new_screen)

static func get_challenge_gameplay_screen(
            _challenge_level: ChallengeConstants.ChallengeLevel, 
            _gameplay_challenge: GameplayConstants.Modes
    ) -> GameplayScreen:
    var config: Dictionary = ChallengeConstants.MAP_CHALLENGES_CONFIGURATION[_gameplay_challenge][_challenge_level].duplicate(true)

    config['game_mode'] = _gameplay_challenge
    
    if not config.has('score_goal'):
        config['score_goal'] = -1

    return GameplayScreen.get_gameplay_using_configuration_dict(config)

func _notification(what: int) -> void:
    match what:
        NOTIFICATION_WM_GO_BACK_REQUEST:
            _on_back_button_pressed.call_deferred()