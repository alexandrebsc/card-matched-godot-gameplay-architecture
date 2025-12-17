class_name Test extends MainLoop

static var total_erros
static var total_passed

func _initialize():
    total_erros = 0
    total_passed = 0
    print("Initialized")

func _process(_delta):
    print('\n> running TestCardsConstants ...')
    TestCardsConstants.new().test()
    
    print('\n> running TestPointsCalculator ...')
    TestPointsCalculator.new().test()

    print('\n> running TestChallengeSaveData ...')
    TestChallengeSaveData.new().test()
    
    return true

func _finalize():
    print_test_summary()

func print_test_summary() -> void:
    print('\n ----- SUMMARY ----- \n ')
    if total_passed > 0:
        print_rich("[color=green][b]%d tests passed[/b][/color]" % total_passed)
    if total_erros > 0:
        print_rich("[color=red][b]%d tests failed[/b][/color]" % total_erros)

static func execute_test(test_callable: Callable):
    print('\n > ', test_callable.get_method(),' ...')
    test_callable.call()

static func test_assert_equal(val_1, val_2):
    if val_1 != val_2:
        print(val_1,'==',val_2)
    test_assert(val_1 == val_2)
    

static func test_assert(assert_result: bool):
    if not assert_result:
        print_rich("\t[color=red][b]TEST FAILED[/b][/color]")
        print_stack()
        total_erros += 1
    else:
        print_rich("\t[color=green][b]TEST PASSED[/b][/color]")
        total_passed += 1