class_name GameplayConstants extends Node

enum Modes {
    CLASSIC,
    INFINITE,
    CHALLENGE_REMEMBER_IT_ALL,
    CHALLENGE_CLASSIC_RUSH,
    CHALLENGE_EVERY_MOVE_COUNTS,
    CHALLENGE_SHUFFLE_CAOS,
    CHALLENGE_TRAP_FIELD,
    CHALLENGE_ULTIMATE_MATCH,
}

const MAP_GAMEPLAY_TITLES = {
    Modes.CLASSIC: 'Classic',
    Modes.INFINITE: 'Infinite',
    Modes.CHALLENGE_REMEMBER_IT_ALL: 'Remember It All',
    Modes.CHALLENGE_CLASSIC_RUSH: 'Classic Rush',
    Modes.CHALLENGE_EVERY_MOVE_COUNTS: 'Every Move Counts',
    Modes.CHALLENGE_SHUFFLE_CAOS: 'Shuffle Caos',
    Modes.CHALLENGE_TRAP_FIELD: 'Booby Trap Field',
    Modes.CHALLENGE_ULTIMATE_MATCH: 'Ultimate Match',
}