class_name UpperGUI extends Control
signal game_timer_timeout
signal pause_button_pressed

const RESERVED_VIEWPORT_RECT_HEIGHT = 150

var score_tween: Tween
var is_count_up_timer: bool
var score_as_goal: bool
var __update_score_label_last_called_value: int

@onready var last_score: int = 0
@onready var total_time: float = 0

func _ready() -> void:
    %ScorePlusLabel.visible = false

func _process(_delta):
    update_timer_text()

func update_timer_text() -> void:
    if %GameTimer.is_stopped():
        return

    if is_count_up_timer:
        %TimerLabel.text = format_float_seconds_to_string_time(total_time - %GameTimer.time_left)
    else:
        %TimerLabel.text = format_float_seconds_to_string_time(%GameTimer.time_left)
        if %GameTimer.time_left < total_time * 0.1:
            %TimerLabel.label_settings.font_color = Constants.COLOR_RED
        else:
            %TimerLabel.label_settings.font_color = Color.WHITE

func setup_timer(time_sec: float  = -1) -> void:
    %TimerLabel.label_settings.font_color = Color.WHITE
    
    if time_sec > 0:
        __start_count_dn_timer(time_sec)
        %TimerLabel.text = format_float_seconds_to_string_time(total_time)
    else:
        __start_count_up_timer()
        %TimerLabel.text = format_float_seconds_to_string_time(0)

func start_timer() -> void:
    %GameTimer.start(total_time)

func __start_count_dn_timer(time_sec: float) -> void:
    total_time = time_sec
    is_count_up_timer = false

func __start_count_up_timer() -> void:
    total_time = 59940
    is_count_up_timer = true
    %GameTimer.one_shot = false

func format_float_seconds_to_string_time(total_seconds: float) -> String:
    var seconds: float = fmod(total_seconds, 60.0)
    var minutes: int = int(total_seconds / 60.0) % 60

    if seconds > 0.1:
        seconds -= 0.04

    var hhmmss_string: String
    
    if is_count_up_timer:
        hhmmss_string = "%02d:%02d" % [minutes, seconds]
    else:
        hhmmss_string = "%02d:%04.1f" % [minutes, seconds]

    return hhmmss_string

func set_score(score: int, animated: bool = true):
    var scored_points :=  score - last_score

    if scored_points == 0:
        return

    if animated:
        %ScorePlusLabel.visible = true
        
        if scored_points < 0:
            %ScorePlusLabel.label_settings.font_color = Constants.COLOR_GREEN if score_as_goal else Constants.COLOR_RED
            %ScorePlusLabel.text = '-%02d' % abs(scored_points)
        else:
            %ScorePlusLabel.label_settings.font_color = Constants.COLOR_RED if score_as_goal else Constants.COLOR_GREEN
            %ScorePlusLabel.text = '+%02d' % scored_points


        var duration: float = 2
        if abs(scored_points) <= 2:
            duration = 0.5 
        elif abs(scored_points) <= 6:
            duration = 1
        elif abs(scored_points) <= 12:
            duration = 1.5
        
        if score_tween != null and score_tween.is_running():
            score_tween.kill()

        score_tween = create_tween()

        __update_score_label_last_called_value = last_score
        score_tween.tween_method(__update_score_label.bind(scored_points), last_score, score, duration).set_ease(Tween.EASE_OUT)
        score_tween.tween_property(%ScorePlusLabel, 'visible', false, 0)
        score_tween.tween_property(self, '__update_score_label_last_called_value', 0, 0)
    else:
        __update_score_label(score)

    last_score = score

func __update_score_label(score: int, audio_reference: int = 0):
    if __update_score_label_last_called_value != score:
        audio_reference *= -1 if score_as_goal else 1
        if audio_reference > 0:
            GlobalAudio.play_sound_effect(%PointIncreaseAudio)
        elif audio_reference < 0:
            GlobalAudio.play_sound_effect(%PointDecreaseAudio)
    
    __update_score_label_last_called_value = score
    
    %ScoreLabel.text = "%04d" % score

func get_time_used() -> float:
    return (total_time - %GameTimer.time_left)

func make_timer_invisible() -> void:
    %TimerLabel.visible = false

func make_score_invisible() -> void:
    %ScoreLabel.visible = false

func _on_game_timer_timeout() -> void:
    if not is_count_up_timer:
        game_timer_timeout.emit()

func _on_pause_button_pressed() -> void:
    GlobalAudio.play_normal_click()
    
    if GameplayScreen.allow_player_inputs:
        pause_button_pressed.emit()
        %PauseButton.disabled = true

func _on_gameplay_screen_pause() -> void:
    %GameTimer.paused = true
    if score_tween != null and score_tween.is_running():
        score_tween.pause()
    else:
        score_tween = null

func _on_gameplay_screen_resume() -> void:
    %GameTimer.paused = false
    %PauseButton.disabled = false
    if score_tween != null:
        score_tween.play()

