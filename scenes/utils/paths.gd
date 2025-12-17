class_name Paths extends RefCounted

# Screens paths
const MAIN_MENU_SCENE_PATH := 'res://scenes/screens/main_menu_screen/main_menu_screen.tscn'
const CUSTOM_MATCH_SCENE_PATH := 'res://scenes/screens/custom_match_screen/custom_match_screen.tscn'
const INFINITE_GAMEPLAY_SCENE_PATH := 'res://scenes/screens/gameplay_screen/infinite/infinite_gameplay_screen.tscn'
const CLASSIC_GAMEPLAY_SCENE_PATH := 'res://scenes/screens/gameplay_screen/classic/classic_gameplay_screen.tscn'
const POINTS_SCENE_PATH := 'res://scenes/screens/points_screen/points_screen.tscn'
const CHALLENGES_LEVEL_SELECTION_SCENE_PATH := 'res://scenes/screens/challenge_selection_screen/challenges_level_selection_screen/challenges_level_selection_screen.tscn'
const CHALLENGE_GAMEPLAY_SELECTION_SCENE_PATH := 'res://scenes/screens/challenge_selection_screen/challenge_gameplay_selection_screen/challenge_gameplay_selection_screen.tscn'
const CHALLENGE_CLASSIC_RUSH_SCENE_PATH := 'res://scenes/screens/gameplay_screen/challenges/challenge_classic_rush_gameplay_screen/challenge_classic_rush_gameplay_screen.tscn'
const CHALLENGE_EVERY_MOVE_COUNTS_SCENE_PATH := 'res://scenes/screens/gameplay_screen/challenges/challenge_every_move_counts_gameplay_screen/challenge_every_move_counts_gameplay_screen.tscn'
const CHALLENGE_REMEMBER_IT_ALL_SCENE_PATH := 'res://scenes/screens/gameplay_screen/challenges/challenge_remember_it_all_gameplay_screen/challenge_remember_it_all_gameplay_screen.tscn'
const CHALLENGE_SHUFFLE_CAOS_SCENE_PATH := 'res://scenes/screens/gameplay_screen/challenges/challenge_shuffle_caos_gameplay_screen/challenge_shuffle_caos_gameplay_screen.tscn'
const CHALLENGE_TRAP_FIELD_SCENE_PATH := 'res://scenes/screens/gameplay_screen/challenges/challenge_trap_field_gameplay_screen/challenge_trap_field_gameplay_screen.tscn'
const CHALLENGE_ULTIMATE_MATCH_SCENE_PATH := 'res://scenes/screens/gameplay_screen/challenges/challenge_ultimate_match_gameplay_screen/challenge_ultimate_match_gameplay_screen.tscn'
const WIKI_SCENE_PATH := 'res://scenes/screens/wiki_screen/wiki_screen.tscn'
const SETTINGS_SCENE_PATH := 'res://scenes/screens/settings_screen/settings_screen.tscn'
const DONATIONS_SCENE_PATH := 'res://scenes/screens/donation_screen/donation_screen.tscn'

# Scenes paths
const POP_UP_SCENE_PATH := 'res://scenes/screens/utils/ui/pop_up/pop_up.tscn'
const TUTORIAL_POP_UP_SCENE_PATH := 'res://scenes/utils/utils/tutorial_pop_up.tscn'
const EFFECT_DISAPPEAR_ANIMATION_SCENE_PATH := 'res://scenes/screens/gameplay_screen/infinite/utils/effect_disappear_animation.tscn'

# Save data paths
const SAVE_DATA_ROOT_DIR := 'user://save_data'
const TUTORIALS_SAVE_DATA := 'user://save_data/tutorials.dat'
const CHALLENGE_SAVE_DATA := 'user://save_data/challenges.dat'
const SETTINGS_SAVE_DATA := 'user://save_data/settings_screen.dat'
const POINTS_SCREEN_SAVE_DATA := 'user://save_data/points_screen.dat'
const CUSTOM_MATCH_SAVE_DATA := 'user://save_data/custom_match_screen.dat'

static func init_save_dir() -> void:
    var error := DirAccess.make_dir_recursive_absolute(SAVE_DATA_ROOT_DIR)

    if not [Error.OK].has(error):
        print_stack()
        printerr('Error while creating save_data dir. Code %d' % error)

# Audio assets paths
const CLICK_BACK_AUDIO_PATH := 'res://assets/audio/click_back.wav'
const CLICK_NORMAL_AUDIO_PATH := 'res://assets/audio/click_normal.wav'
const CLICK_TOGGLE_AUDIO_PATH := 'res://assets/audio/click_toggle.wav'
const TUTORIAL_POP_UP_AUDIO_PATH := 'res://assets/audio/pop_up.wav'
const FLIPPED_SHUFFLE_AUDIO_PATH := 'res://assets/audio/flipped_shuffle.wav'
const MATCHED_NORMAL_AUDIO_PATH := 'res://assets/audio/matched.wav'
const MATCHED_SPECIAL_AUDIO_PATH := 'res://assets/audio/matched_special.wav'
const NEW_CARD_AUDIO_PATH := 'res://assets/audio/new_card.wav'
const EXPLOSION_AUDIO_PATH := 'res://assets/audio/explosion.wav'
const THIEF_AUDIO_PATH := 'res://assets/audio/thief.wav'
const LOCK_AUDIO_PATH := 'res://assets/audio/lock.wav'
const UNLOCK_AUDIO_PATH := 'res://assets/audio/unlock.wav'
const WICK_BURNING_AUDIO_PATH := 'res://assets/audio/wick_burning.wav'
const JAIL_CLOSING_AUDIO_PATH := 'res://assets/audio/jail_closing.wav'
const RANDOM_CARD_AUDIO_PATH := 'res://assets/audio/random_card.wav'
const JOKER_CARD_AUDIO_PATH := 'res://assets/audio/joker_card.wav'
const WIN_AUDIO_PATH := 'res://assets/audio/win.wav'
const LOSE_AUDIO_PATH := 'res://assets/audio/lose.wav'