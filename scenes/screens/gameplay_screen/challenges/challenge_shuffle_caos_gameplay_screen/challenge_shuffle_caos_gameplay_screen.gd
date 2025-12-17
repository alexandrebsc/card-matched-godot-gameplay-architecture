class_name ChallengeShuffleCaosGameplayScreen extends InifiniteGameplay

@export var shuffle_rate_in_seconds: int = 30

var timer_node: Timer

func _init() -> void:
    game_mode = GameplayConstants.Modes.CHALLENGE_SHUFFLE_CAOS
    is_challenge_gameplay = true

func _ready() -> void:
    await super._ready()
    __create_shuffle_timer()

func _on_pause() -> void:
    super._on_pause()
    if timer_node != null:
        timer_node.paused = true
        print('Shuffle timer paused at %d' % timer_node.time_left)

func _on_resume() -> void:
    super._on_resume()
    if timer_node != null:
        timer_node.paused = false
        print('Shuffle timer resumed at %d' % timer_node.time_left)

func __create_shuffle_timer() -> void:
    timer_node = Timer.new()
    timer_node.name = 'ShuffleTimer'
    timer_node.wait_time = shuffle_rate_in_seconds
    add_child(timer_node)
    timer_node.timeout.connect(__safe_async_shuffle_cards)
    timer_node.start()

func __safe_async_shuffle_cards() -> void:
    callable_queue.add_queue(effects_handler.async_trigger_shuffle_effect.bind([]))

func __async_shuffle_cards() -> void:
    await effects_handler.async_trigger_shuffle_effect([])

func _virtual_is_challenge_completed() -> bool:
    return score >= score_goal

func _virtual_init_challenge_config(_challenge_config_dict):
    super._virtual_init_challenge_config(_challenge_config_dict)
    shuffle_rate_in_seconds = _challenge_config_dict['shuffle_rate_in_seconds']