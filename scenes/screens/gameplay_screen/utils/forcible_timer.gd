class_name ForcibleTimer extends Timer

func _ready() -> void:
    timeout.connect(queue_free)

func force_signal_and_free():
    if not is_queued_for_deletion():
        stop()
        timeout.emit()
