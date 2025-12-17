class_name TestChallengeSaveData extends RefCounted

func test() -> void:
    Test.execute_test(test_get_crow_level_by_id)
    Test.execute_test(test_get_unlocked_crowns_levels_by_id)
    Test.execute_test(test_get_unlocked_challenges_for_given_crown_by_id)
    Test.execute_test(test_get_next_challenge_level_and_gameplay_type)
    Test.execute_test(test_get_challenge_id)

func test_get_crow_level_by_id():
    __test_get_crow_level_by_id(0, ChallengeConstants.ChallengeLevel.NONE)
    __test_get_crow_level_by_id(5, ChallengeConstants.ChallengeLevel.NONE)
    __test_get_crow_level_by_id(6, ChallengeConstants.ChallengeLevel.NOVICE)
    __test_get_crow_level_by_id(13, ChallengeConstants.ChallengeLevel.APPRENTICE)
    __test_get_crow_level_by_id(29, ChallengeConstants.ChallengeLevel.MASTER)
    __test_get_crow_level_by_id(30, ChallengeConstants.ChallengeLevel.GRANDMASTER)

func __test_get_crow_level_by_id(id: int, expected_result: int):
    Test.test_assert_equal(ChallengesSaveData.__get_crow_level_by_id(id), expected_result)

func test_get_unlocked_crowns_levels_by_id():
    __test_get_unlocked_crowns_levels_by_id(0, [ChallengeConstants.ChallengeLevel.NONE, ChallengeConstants.ChallengeLevel.NOVICE])
    __test_get_unlocked_crowns_levels_by_id(5, [ChallengeConstants.ChallengeLevel.NONE, ChallengeConstants.ChallengeLevel.NOVICE])
    __test_get_unlocked_crowns_levels_by_id(6, [ChallengeConstants.ChallengeLevel.NONE, ChallengeConstants.ChallengeLevel.NOVICE, ChallengeConstants.ChallengeLevel.APPRENTICE])
    __test_get_unlocked_crowns_levels_by_id(17, [ChallengeConstants.ChallengeLevel.NONE, ChallengeConstants.ChallengeLevel.NOVICE, ChallengeConstants.ChallengeLevel.APPRENTICE, ChallengeConstants.ChallengeLevel.EXPERT])
    __test_get_unlocked_crowns_levels_by_id(24, [ChallengeConstants.ChallengeLevel.NONE, ChallengeConstants.ChallengeLevel.NOVICE, ChallengeConstants.ChallengeLevel.APPRENTICE, ChallengeConstants.ChallengeLevel.EXPERT, ChallengeConstants.ChallengeLevel.MASTER, ChallengeConstants.ChallengeLevel.GRANDMASTER])
    __test_get_unlocked_crowns_levels_by_id(30, [ChallengeConstants.ChallengeLevel.NONE, ChallengeConstants.ChallengeLevel.NOVICE, ChallengeConstants.ChallengeLevel.APPRENTICE, ChallengeConstants.ChallengeLevel.EXPERT, ChallengeConstants.ChallengeLevel.MASTER, ChallengeConstants.ChallengeLevel.GRANDMASTER])

func __test_get_unlocked_crowns_levels_by_id(id: int, expected_result: Array):
    Test.test_assert_equal(ChallengesSaveData.__get_unlocked_crowns_levels_by_id(id), expected_result)

func test_get_unlocked_challenges_for_given_crown_by_id():
    __test_get_unlocked_challenges_for_given_crown_by_id(0,ChallengeConstants.ChallengeLevel.NOVICE,[GameplayConstants.Modes.CHALLENGE_CLASSIC_RUSH])
    __test_get_unlocked_challenges_for_given_crown_by_id(0,ChallengeConstants.ChallengeLevel.APPRENTICE,[])
    __test_get_unlocked_challenges_for_given_crown_by_id(1,ChallengeConstants.ChallengeLevel.NOVICE,[GameplayConstants.Modes.CHALLENGE_CLASSIC_RUSH, GameplayConstants.Modes.CHALLENGE_TRAP_FIELD])
    __test_get_unlocked_challenges_for_given_crown_by_id(1,ChallengeConstants.ChallengeLevel.APPRENTICE,[])
    __test_get_unlocked_challenges_for_given_crown_by_id(6,ChallengeConstants.ChallengeLevel.APPRENTICE,[GameplayConstants.Modes.CHALLENGE_CLASSIC_RUSH])
    __test_get_unlocked_challenges_for_given_crown_by_id(25,ChallengeConstants.ChallengeLevel.GRANDMASTER,[GameplayConstants.Modes.CHALLENGE_CLASSIC_RUSH, GameplayConstants.Modes.CHALLENGE_TRAP_FIELD])
    __test_get_unlocked_challenges_for_given_crown_by_id(29,ChallengeConstants.ChallengeLevel.GRANDMASTER,[GameplayConstants.Modes.CHALLENGE_CLASSIC_RUSH, GameplayConstants.Modes.CHALLENGE_TRAP_FIELD, GameplayConstants.Modes.CHALLENGE_EVERY_MOVE_COUNTS, GameplayConstants.Modes.CHALLENGE_SHUFFLE_CAOS, GameplayConstants.Modes.CHALLENGE_REMEMBER_IT_ALL, GameplayConstants.Modes.CHALLENGE_ULTIMATE_MATCH])

func __test_get_unlocked_challenges_for_given_crown_by_id(
            id: int, 
            crown: ChallengeConstants.ChallengeLevel, 
            expected_result: Array
    ):
    Test.test_assert_equal(ChallengesSaveData.__get_unlocked_challenges_for_given_crown_by_id(crown, id), expected_result)


func test_get_next_challenge_level_and_gameplay_type():
    __test_get_next_challenge_level_and_gameplay_type(0, [ChallengeConstants.ChallengeLevel.NOVICE, GameplayConstants.Modes.CHALLENGE_CLASSIC_RUSH])
    __test_get_next_challenge_level_and_gameplay_type(6, [ChallengeConstants.ChallengeLevel.APPRENTICE, GameplayConstants.Modes.CHALLENGE_CLASSIC_RUSH])
    __test_get_next_challenge_level_and_gameplay_type(7, [ChallengeConstants.ChallengeLevel.APPRENTICE, GameplayConstants.Modes.CHALLENGE_TRAP_FIELD])
    __test_get_next_challenge_level_and_gameplay_type(29, [ChallengeConstants.ChallengeLevel.GRANDMASTER, GameplayConstants.Modes.CHALLENGE_ULTIMATE_MATCH])
    __test_get_next_challenge_level_and_gameplay_type(30, [])

func __test_get_next_challenge_level_and_gameplay_type(id: int, expected_result: Array):
    Test.test_assert_equal(ChallengesSaveData.get_next_challenge_level_and_gameplay_type(id), expected_result)

func test_get_challenge_id():
    __test_get_challenge_id(ChallengeConstants.ChallengeLevel.NOVICE, GameplayConstants.Modes.CHALLENGE_CLASSIC_RUSH, 1)
    __test_get_challenge_id(ChallengeConstants.ChallengeLevel.NOVICE, GameplayConstants.Modes.CHALLENGE_ULTIMATE_MATCH, 6)
    __test_get_challenge_id(ChallengeConstants.ChallengeLevel.APPRENTICE, GameplayConstants.Modes.CHALLENGE_CLASSIC_RUSH, 7)
    __test_get_challenge_id(ChallengeConstants.ChallengeLevel.GRANDMASTER, GameplayConstants.Modes.CHALLENGE_ULTIMATE_MATCH, 30)

func __test_get_challenge_id(crown_level: ChallengeConstants.ChallengeLevel, challenge_mode: GameplayConstants.Modes, expected_result: int):
    Test.test_assert_equal(ChallengesSaveData.get_challenge_id(crown_level, challenge_mode), expected_result)
