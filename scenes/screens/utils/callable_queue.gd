class_name CallableQueue extends Node

signal unlocked

var has_logged_process_skipped: bool = false
var __callable_queue := Array()

@onready var __locked: bool = false

func _ready() -> void:
    pass

func _process(_delta: float) -> void:
    if __callable_queue.size() <= 0 or __locked:
        if __locked:
            if not has_logged_process_skipped:
                has_logged_process_skipped = true
                print(Time.get_unix_time_from_system(), ' process skipped due to lock ')
        return

    has_logged_process_skipped = false
    __locked = true

    for callable in __callable_queue:
        print(Time.get_unix_time_from_system(), ' calling ', callable.get_method(), callable.get_bound_arguments())
        await callable.call()

    __callable_queue.clear()
    
    __locked = false
    print(Time.get_unix_time_from_system(), ' done processing queue ')
    unlocked.emit()

func add_queue(callable: Callable):
    if __locked:
        print(Time.get_unix_time_from_system(), ' awaiting to add ', callable.get_method(), callable.get_bound_arguments())
        await unlocked
    __locked = true
    __callable_queue.append(callable)
    __locked = false
    print(Time.get_unix_time_from_system(), ' added to queue ', callable.get_method(), callable.get_bound_arguments())
    unlocked.emit()
