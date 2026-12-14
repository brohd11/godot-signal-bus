class_name SignalBusSingleton
extends "res://addons/_lib/singleton/src/singleton_base.gd" #! ext Singletons.Base

const SignalBus = preload("res://addons/_lib/signal_bus/src/signal_bus.gd")

#! gdp-strip-cast PE_STRIP_CAST_SCRIPT, SignalBus
const PE_STRIP_CAST_SCRIPT = preload("res://addons/_lib/signal_bus/src/signal_bus_singleton.gd")

static func get_singleton_name() -> String:
	return "SignalBusSingleton"

static func _get_singleton_node_path() -> String:
	return RUNTIME_NODE_PATH

static func get_instance() -> SignalBusSingleton:
	return _get_instance(PE_STRIP_CAST_SCRIPT)

static func instance_valid() -> bool:
	return _instance_valid(PE_STRIP_CAST_SCRIPT)

static func call_on_ready(callable:Callable, print_err:bool=true) -> void:
	_call_on_ready(PE_STRIP_CAST_SCRIPT, callable, print_err)

func _get_ready_bool() -> bool:
	return is_node_ready()


static func subscribe(bus_name:StringName, signal_name:StringName, callable:Callable) -> void:
	var bus:SignalBus = get_bus(bus_name)
	bus.subscribe(signal_name, callable)

static func unsubscribe(bus_name:StringName, signal_name:StringName, callable:Callable) -> void:
	var bus:SignalBus = get_bus(bus_name)
	bus.unsubscribe(signal_name, callable)
	if not bus.has_signals():
		get_instance()._bus_instances.erase(bus_name)

static func signal_emit(bus_name:StringName, signal_name:StringName, data:Dictionary={}) -> void:
	var bus:SignalBus = get_bus(bus_name)
	bus.signal_emit(signal_name, data)

static func signal_emitv(bus_name:StringName, signal_name:StringName, arg_array:Array=[]) -> void:
	var bus:SignalBus = get_bus(bus_name)
	bus.signal_emitv(signal_name, arg_array)


static func get_bus(bus_name:StringName) -> SignalBus:
	var ins:PE_STRIP_CAST_SCRIPT = get_instance()
	return ins.create_or_get_bus(bus_name)

static func get_bus_names() -> Array:
	var ins:PE_STRIP_CAST_SCRIPT = get_instance()
	return ins._bus_instances.keys()


var _bus_instances:Dictionary = {}

func create_or_get_bus(bus_name:StringName) -> SignalBus:
	if _bus_instances.has(bus_name):
		return _bus_instances[bus_name]
	var new_bus:SignalBus = SignalBus.new()
	_bus_instances[bus_name] = new_bus
	return new_bus
