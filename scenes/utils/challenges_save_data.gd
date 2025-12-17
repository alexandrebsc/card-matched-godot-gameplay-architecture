class_name ChallengesSaveData extends RefCounted

## Starts from 1 to 6 following the crown and challenge sequences declared in ChallengeConstants.
## >  0: no challenge completed;
## >  1: [novice, classic rush] completed;
## >  2: [novice, trap field] completed;
## >  3: [novice, every move counts] completed;
## >  4: [novice, shuffle caos] completed;
## >  5: [novice, remeber it all] completed;
## >  6: [novice, ultimate match] completed;
## >  7: [apprentice, classic rush] completed;
## [...]
static var current_challenge_id = null:
    set(value):
        if value == null or value == last_saved_current_challenge_id:
            return 
        
        current_challenge_id = value
        __save_configuration()
    get():
        if current_challenge_id == null:
            current_challenge_id = __get_stored_current_challenge_id()
        return current_challenge_id

static var last_saved_current_challenge_id

static func get_challenge_id(crown_level: ChallengeConstants.ChallengeLevel, challenge_mode: GameplayConstants.Modes) -> int:
    var crown_sequence := Array(ChallengeConstants.CROWN_SEQUENCE)
    var challenge_sequence := Array(ChallengeConstants.CHALLENGE_SEQUENCE)

    var current_crown_index = crown_sequence.find(crown_level) - 1
    var challenge_index = challenge_sequence.find(challenge_mode) + 1
    
    return (current_crown_index * ChallengeConstants.CHALLENGE_SEQUENCE.size()) + challenge_index

static func get_current_crown_level() -> ChallengeConstants.ChallengeLevel:
    return __get_crow_level_by_id(current_challenge_id)

static func __get_crow_level_by_id(challenge_id: int) -> ChallengeConstants.ChallengeLevel:
    var max_crown_id: int = (ChallengeConstants.CROWN_SEQUENCE.size() - 1) * ChallengeConstants.CHALLENGE_SEQUENCE.size()
    
    for crown_last_id in range(max_crown_id, 0, -ChallengeConstants.CHALLENGE_SEQUENCE.size()):
        if challenge_id >= crown_last_id:
            # NOTE: it is know that the division will never return a float
            @warning_ignore("integer_division")
            return ChallengeConstants.CROWN_SEQUENCE[(crown_last_id / ChallengeConstants.CHALLENGE_SEQUENCE.size())]

    return ChallengeConstants.ChallengeLevel.NONE

static func get_current_unlocked_crowns_levels() -> Array:
    return __get_unlocked_crowns_levels_by_id(current_challenge_id)

static func __get_unlocked_crowns_levels_by_id(challenge_id: int) -> Array:
    var current_crown = __get_crow_level_by_id(challenge_id)
    var crown_sequence := Array(ChallengeConstants.CROWN_SEQUENCE)

    var current_crown_index = crown_sequence.find(current_crown)
    if current_crown_index + 1 >= crown_sequence.size():
        return crown_sequence
    else:
        return crown_sequence.slice(0, current_crown_index + 2)

static func get_current_unlocked_challenges_for_given_crown(given_crown: ChallengeConstants.ChallengeLevel) -> Array:
    return __get_unlocked_challenges_for_given_crown_by_id(given_crown, current_challenge_id)

static func __get_unlocked_challenges_for_given_crown_by_id(given_crown: ChallengeConstants.ChallengeLevel, challenge_id: int) -> Array:
    var challenge_crown = __get_crow_level_by_id(challenge_id)
    var crown_sequence := Array(ChallengeConstants.CROWN_SEQUENCE)
    var challenge_sequence := Array(ChallengeConstants.CHALLENGE_SEQUENCE)

    var current_crown_index = crown_sequence.find(challenge_crown)
    var given_crown_index = crown_sequence.find(given_crown)

    if current_crown_index >= given_crown_index:
        return challenge_sequence
    elif current_crown_index + 1 < given_crown_index:
        return Array()
    else:
        var unlocked_challenges = (challenge_id + 1) % ChallengeConstants.CHALLENGE_SEQUENCE.size()
        
        if unlocked_challenges == 0:
            return ChallengeConstants.CHALLENGE_SEQUENCE

        return challenge_sequence.slice(0, unlocked_challenges)

## Returns empty array if is last challenge of the sequence
## Otherwise, returns [ChallengeConstants.ChallengeLevel, GameplayConstants.Modes]
static func get_next_to_current_challenge_level_and_gameplay_type() -> Array:
    return get_next_challenge_level_and_gameplay_type(current_challenge_id)

## Returns empty array if is last challenge of the sequence.
## Otherwise, returns [ChallengeConstants.ChallengeLevel, GameplayConstants.Modes]
static func get_next_challenge_level_and_gameplay_type(challenge_id: int) -> Array:
    var max_crown_id: int = (ChallengeConstants.CROWN_SEQUENCE.size() - 1) * ChallengeConstants.CHALLENGE_SEQUENCE.size()

    if challenge_id >= max_crown_id:
        return Array()

    var next_challenge_crown = __get_unlocked_crowns_levels_by_id(challenge_id)[-1]
    var next_challenge = __get_unlocked_challenges_for_given_crown_by_id(
            next_challenge_crown, 
            challenge_id,
    )[-1]

    return [next_challenge_crown, next_challenge]

static func __get_stored_current_challenge_id() -> int:
    var save_file = FileAccess.open_encrypted(
            Paths.CHALLENGE_SAVE_DATA,
            FileAccess.READ, 
            Constants.PASS_FOR_ENCRYPTED_SAVE_DATA
        )

    if save_file != null:
        return save_file.get_var(true)
    else:
        var open_file_error = FileAccess.get_open_error()
        if open_file_error != ERR_FILE_NOT_FOUND:
            print_stack()
            printerr('Error trying to load data %d' % open_file_error)
    
    return 0

static func __save_configuration() -> void:
    var save_file = FileAccess.open_encrypted(
            Paths.CHALLENGE_SAVE_DATA,
            FileAccess.WRITE, 
            Constants.PASS_FOR_ENCRYPTED_SAVE_DATA
        )

    if save_file != null:
        save_file.resize(0)
        save_file.store_var(current_challenge_id)
        last_saved_current_challenge_id = current_challenge_id
    else:
        print_stack()
        printerr('Error trying to save data %d' % FileAccess.get_open_error())
