class_name ChallengesLevelSelectionScreen extends Screen

@onready var map_crown_levels_to_buttons: Dictionary = {
    ChallengeConstants.ChallengeLevel.NOVICE: %NoviceButton,
    ChallengeConstants.ChallengeLevel.APPRENTICE: %ApprenticeButton,
    ChallengeConstants.ChallengeLevel.EXPERT: %ExpertButton,
    ChallengeConstants.ChallengeLevel.MASTER: %MasterButton,
    ChallengeConstants.ChallengeLevel.GRANDMASTER: %GrandmasterButton,
}

func _ready() -> void:
    %Crown.crown_type = ChallengesSaveData.get_current_crown_level()
    _enable_buttons_for_unlocked_levels()

    if ChallengesSaveData.get_next_to_current_challenge_level_and_gameplay_type().size() == 0:
        %PlayNextButton.visible = false

func _enable_buttons_for_unlocked_levels() -> void:
    var unlocked_levels := ChallengesSaveData.get_current_unlocked_crowns_levels()
    
    for level in unlocked_levels:
        if level == ChallengeConstants.ChallengeLevel.NONE:
            continue
            
        var level_button: Button = map_crown_levels_to_buttons[level]
        level_button.disabled = false

func _on_grandmaster_pressed() -> void:
    GlobalAudio.play_normal_click()
    __request_change_screen_to_gameplay_selection(ChallengeConstants.ChallengeLevel.GRANDMASTER)

func _on_master_pressed() -> void:
    GlobalAudio.play_normal_click()
    __request_change_screen_to_gameplay_selection(ChallengeConstants.ChallengeLevel.MASTER)

func _on_expert_pressed() -> void:
    GlobalAudio.play_normal_click()
    __request_change_screen_to_gameplay_selection(ChallengeConstants.ChallengeLevel.EXPERT)

func _on_apprentice_pressed() -> void:
    GlobalAudio.play_normal_click()
    __request_change_screen_to_gameplay_selection(ChallengeConstants.ChallengeLevel.APPRENTICE)

func _on_novice_pressed() -> void:
    GlobalAudio.play_normal_click()
    __request_change_screen_to_gameplay_selection(ChallengeConstants.ChallengeLevel.NOVICE)

func __request_change_screen_to_gameplay_selection(challenge_level: ChallengeConstants.ChallengeLevel):
    var new_screen: ChallengeGameplaySelectionScreen = GlobalPreloaded.screens[Paths.CHALLENGE_GAMEPLAY_SELECTION_SCENE_PATH].instantiate()
    new_screen.challenge_level = challenge_level
    requested_change_screen.emit(new_screen)

func _on_back_pressed() -> void:
    GlobalAudio.play_back_click()
    var new_screen = GlobalPreloaded.screens[Paths.MAIN_MENU_SCENE_PATH].instantiate()
    requested_change_screen.emit(new_screen)

func _on_play_next_button_pressed() -> void:
    GlobalAudio.play_normal_click()
    var next := ChallengesSaveData.get_next_to_current_challenge_level_and_gameplay_type()
    print(next[0])
    print(next[1])

    var new_screen := ChallengeGameplaySelectionScreen.get_challenge_gameplay_screen(
            next[0],
            next[1]
    )

    requested_change_screen.emit(new_screen)

func _notification(what: int) -> void:
    match what:
        NOTIFICATION_WM_GO_BACK_REQUEST:
            _on_back_pressed.call_deferred()