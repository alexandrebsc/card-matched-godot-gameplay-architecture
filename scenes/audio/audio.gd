class_name Audio extends Node

const CLICK_BACK_STREAM = preload(Paths.CLICK_BACK_AUDIO_PATH)
const CLICK_NORMAL_STREAM = preload(Paths.CLICK_NORMAL_AUDIO_PATH)
const CLICK_TOGGLE_STREAM = preload(Paths.CLICK_TOGGLE_AUDIO_PATH)

const TUTORIAL_POP_UP_STREAM = preload(Paths.TUTORIAL_POP_UP_AUDIO_PATH)

func play_normal_click():
	__play_sound_effect(CLICK_NORMAL_STREAM)

func play_toggle_click(toggled: bool):
	if toggled:
		__play_sound_effect(CLICK_TOGGLE_STREAM)
	else:
		__play_sound_effect(CLICK_NORMAL_STREAM)

func play_back_click():
	__play_sound_effect(CLICK_BACK_STREAM)

func play_tutorial_pop_up():
	__play_sound_effect(TUTORIAL_POP_UP_STREAM)

func __play_sound_effect(stream):
	if SettingsScreen.is_sound_enabled:
		%SoundEffect.stream = stream
		%SoundEffect.play()

func play_sound_effect(node: AudioStreamPlayer, stream = null) -> void:
	if SettingsScreen.is_sound_enabled:
		if stream != null:
			node.stream = stream
		node.play()

func wrap_sound_effect(callable: Callable) -> void:
	if SettingsScreen.is_sound_enabled:
		callable.call()

func start_music():
	# NOTE: Intecionally force disable music feature
	if true:
		return
	
	var tween := create_tween()
	%Music.volume_db = -30
	%Music.play()
	tween.tween_property(%Music, 'volume_db', -25, 10)

func stop_music(force: bool = false):
	if force:
		%Music.stop()
		return

	if not SettingsScreen.is_music_enabled:
		return

	var tween := create_tween()
	tween.tween_property(%Music, 'volume_db', -40, 2)
	tween.tween_callback(%Music.stop)
