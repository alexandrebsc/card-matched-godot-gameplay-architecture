class_name ChallengeConstants extends RefCounted

enum ChallengeLevel {
    NONE,
    NOVICE,
    APPRENTICE,
    EXPERT,
    MASTER,
    GRANDMASTER,
}

const CROWN_SEQUENCE = [
    ChallengeLevel.NONE,
    ChallengeLevel.NOVICE,
    ChallengeLevel.APPRENTICE,
    ChallengeLevel.EXPERT,
    ChallengeLevel.MASTER,
    ChallengeLevel.GRANDMASTER,
]

const CHALLENGE_SEQUENCE = [
    GameplayConstants.Modes.CHALLENGE_CLASSIC_RUSH,
    GameplayConstants.Modes.CHALLENGE_TRAP_FIELD,
    GameplayConstants.Modes.CHALLENGE_EVERY_MOVE_COUNTS,
    GameplayConstants.Modes.CHALLENGE_SHUFFLE_CAOS,
    GameplayConstants.Modes.CHALLENGE_REMEMBER_IT_ALL,
    GameplayConstants.Modes.CHALLENGE_ULTIMATE_MATCH,
]

const MAP_CHALLENGES_TITLE = {
    ChallengeLevel.NONE: 'None',
    ChallengeLevel.NOVICE: 'Novice',
    ChallengeLevel.APPRENTICE: 'Apprentice',
    ChallengeLevel.EXPERT: 'Expert',
    ChallengeLevel.MASTER: 'Master',
    ChallengeLevel.GRANDMASTER: 'Grandmaster',
}

const MAP_CHALLENGES_CONFIGURATION = {
    GameplayConstants.Modes.CHALLENGE_REMEMBER_IT_ALL: {
        ChallengeLevel.NOVICE: {
            'board_number_of_cards': 10,
            'game_duration_in_seconds': 60,
            'max_moves': 2,
            'challenge_config_dict': {
                'challenge_level': ChallengeLevel.NOVICE,
                'show_all_cards_duration_in_seconds':10,
            },
        },
        ChallengeLevel.APPRENTICE: {
            'board_number_of_cards': 10,
            'game_duration_in_seconds': 30,
            'max_moves': 1,
            'challenge_config_dict': {
                'challenge_level': ChallengeLevel.APPRENTICE,
                'show_all_cards_duration_in_seconds':10,
            },
        },
        ChallengeLevel.EXPERT: {
            'board_number_of_cards': 12,
            'game_duration_in_seconds': 30,
            'max_moves': 2,
            'challenge_config_dict': {
                'challenge_level': ChallengeLevel.EXPERT,
                'show_all_cards_duration_in_seconds':10,
            },
        },
        ChallengeLevel.MASTER: {
            'board_number_of_cards': 16,
            'game_duration_in_seconds': 45,
            'max_moves': 2,
            'challenge_config_dict': {
                'challenge_level': ChallengeLevel.MASTER,
                'show_all_cards_duration_in_seconds': 15,
            },
        },
        ChallengeLevel.GRANDMASTER: {
            'board_number_of_cards': 16,
            'game_duration_in_seconds': 45,
            'max_moves': 1,
            'challenge_config_dict': {
                'challenge_level': ChallengeLevel.GRANDMASTER,
                'show_all_cards_duration_in_seconds':15,
            },
        },
    },
    GameplayConstants.Modes.CHALLENGE_CLASSIC_RUSH: {
        ChallengeLevel.NOVICE: {
            'board_number_of_cards': 10,
            'game_duration_in_seconds': 40,
            'max_moves': 20,
            'challenge_config_dict': {
                'challenge_level': ChallengeLevel.NOVICE,
            },
        },
        ChallengeLevel.APPRENTICE: {
            'board_number_of_cards': 16,
            'game_duration_in_seconds': 40,
            'max_moves': 20,
            'challenge_config_dict': {
                'challenge_level': ChallengeLevel.APPRENTICE,
            },
        },
        ChallengeLevel.EXPERT: {
            'board_number_of_cards': 20,
            'game_duration_in_seconds': 45,
            'max_moves': 20,
            'challenge_config_dict': {
                'challenge_level': ChallengeLevel.EXPERT,
            },
        },
        ChallengeLevel.MASTER: {
            'board_number_of_cards': 24,
            'game_duration_in_seconds': 50,
            'max_moves': 25,
            'challenge_config_dict': {
                'challenge_level': ChallengeLevel.MASTER,
            },
        },
        ChallengeLevel.GRANDMASTER: {
            'board_number_of_cards': 24,
            'game_duration_in_seconds': 45,
            'max_moves': 20,
            'challenge_config_dict': {
                'challenge_level': ChallengeLevel.GRANDMASTER,
            },
        },
    },
    GameplayConstants.Modes.CHALLENGE_EVERY_MOVE_COUNTS: {
        ChallengeLevel.NOVICE: {
            'board_number_of_cards': 9,
            'game_duration_in_seconds': -1,
            'max_moves': 40,
            'challenge_config_dict': {
                'challenge_level': ChallengeLevel.NOVICE,
            },
            'score_goal': 50,
        },
        ChallengeLevel.APPRENTICE: {
            'board_number_of_cards': 12,
            'game_duration_in_seconds': -1,
            'max_moves': 40,
            'challenge_config_dict': {
                'challenge_level': ChallengeLevel.APPRENTICE,
            },
            'score_goal': 60,
        },
        ChallengeLevel.EXPERT: {
            'board_number_of_cards': 12,
            'game_duration_in_seconds': -1,
            'max_moves': 70,
            'challenge_config_dict': {
                'challenge_level': ChallengeLevel.EXPERT,
            },
            'score_goal': 100,
        },
        ChallengeLevel.MASTER: {
            'board_number_of_cards': 16,
            'game_duration_in_seconds': -1,
            'max_moves': 75,
            'challenge_config_dict': {
                'challenge_level': ChallengeLevel.MASTER,
            },
            'score_goal': 150,
        },
        ChallengeLevel.GRANDMASTER: {
            'board_number_of_cards': 16,
            'game_duration_in_seconds': -1,
            'max_moves': 90,
            'challenge_config_dict': {
                'challenge_level': ChallengeLevel.GRANDMASTER,
            },
            'score_goal': 200,
        },
    },
    GameplayConstants.Modes.CHALLENGE_SHUFFLE_CAOS: {
        ChallengeLevel.NOVICE: {
            'board_number_of_cards': 9,
            'game_duration_in_seconds': 180,
            'max_moves': -1,
            'challenge_config_dict': {
                'challenge_level': ChallengeLevel.NOVICE,
                'shuffle_rate_in_seconds': 30,
            },
            'score_goal': 50,
        },
        ChallengeLevel.APPRENTICE: {
            'board_number_of_cards': 9,
            'game_duration_in_seconds': 120,
            'max_moves': -1,
            'challenge_config_dict': {
                'challenge_level': ChallengeLevel.APPRENTICE,
                'shuffle_rate_in_seconds': 30,
            },
            'score_goal': 50,
        },
        ChallengeLevel.EXPERT: {
            'board_number_of_cards': 12,
            'game_duration_in_seconds': 120,
            'max_moves': -1,
            'challenge_config_dict': {
                'challenge_level': ChallengeLevel.EXPERT,
                'shuffle_rate_in_seconds': 30,
            },
            'score_goal': 60,
        },
        ChallengeLevel.MASTER: {
            'board_number_of_cards': 12,
            'game_duration_in_seconds': 120,
            'max_moves': -1,
            'challenge_config_dict': {
                'challenge_level': ChallengeLevel.MASTER,
                'shuffle_rate_in_seconds': 20,
            },
            'score_goal': 60,
        },
        ChallengeLevel.GRANDMASTER: {
            'board_number_of_cards': 14,
            'game_duration_in_seconds': 120,
            'max_moves': -1,
            'challenge_config_dict': {
                'challenge_level': ChallengeLevel.GRANDMASTER,
                'shuffle_rate_in_seconds': 20,
            },
            'score_goal': 70,
        },
    },
    GameplayConstants.Modes.CHALLENGE_TRAP_FIELD: {
        ChallengeLevel.NOVICE: {
            'board_number_of_cards': 12,
            'game_duration_in_seconds': 120,
            'max_moves': -1,
            'challenge_config_dict': {
                'challenge_level': ChallengeLevel.NOVICE,
            },
            'score_goal': 20,
        },
        ChallengeLevel.APPRENTICE: {
            'board_number_of_cards': 12,
            'game_duration_in_seconds': 120,
            'max_moves': -1,
            'challenge_config_dict': {
                'challenge_level': ChallengeLevel.APPRENTICE,
            },
            'score_goal': 40,
        },
        ChallengeLevel.EXPERT: {
            'board_number_of_cards': 12,
            'game_duration_in_seconds': 120,
            'max_moves': -1,
            'challenge_config_dict': {
                'challenge_level': ChallengeLevel.EXPERT,
            },
            'score_goal': 60,
        },
        ChallengeLevel.MASTER: {
            'board_number_of_cards': 12,
            'game_duration_in_seconds': 140,
            'max_moves': -1,
            'challenge_config_dict': {
                'challenge_level': ChallengeLevel.MASTER,
            },
            'score_goal': 80,
        },
        ChallengeLevel.GRANDMASTER: {
            'board_number_of_cards': 12,
            'game_duration_in_seconds': 120,
            'max_moves': -1,
            'challenge_config_dict': {
                'challenge_level': ChallengeLevel.GRANDMASTER,
            },
            'score_goal': 80,
        },
    },
    GameplayConstants.Modes.CHALLENGE_ULTIMATE_MATCH: {
        ChallengeLevel.NOVICE: {
            'board_number_of_cards': 10,
            'game_duration_in_seconds': 180,
            'max_moves': 70,
            'challenge_config_dict': {
                'challenge_level': ChallengeLevel.NOVICE,
            },
            'score_goal': 60,
        },
        ChallengeLevel.APPRENTICE: {
            'board_number_of_cards': 12,
            'game_duration_in_seconds': 180,
            'max_moves': 100,
            'challenge_config_dict': {
                'challenge_level': ChallengeLevel.APPRENTICE,
            },
            'score_goal': 90,
        },
        ChallengeLevel.EXPERT: {
            'board_number_of_cards': 12,
            'game_duration_in_seconds': 180,
            'max_moves': 100,
            'challenge_config_dict': {
                'challenge_level': ChallengeLevel.EXPERT,
            },
            'score_goal': 110,
        },
        ChallengeLevel.MASTER: {
            'board_number_of_cards': 12,
            'game_duration_in_seconds': 180,
            'max_moves': 150,
            'challenge_config_dict': {
                'challenge_level': ChallengeLevel.MASTER,
            },
            'score_goal': 130,
        },
        ChallengeLevel.GRANDMASTER: {
            'board_number_of_cards': 12,
            'game_duration_in_seconds': 180,
            'max_moves': 150,
            'challenge_config_dict': {
                'challenge_level': ChallengeLevel.GRANDMASTER,
            },
            'score_goal': 150,
        },
    },
}