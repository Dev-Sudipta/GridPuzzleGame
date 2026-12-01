extends Node


const SFX := {
	"buttonclick": preload("res://assets/audio/Button Click - Positive.wav"),
	"gridclick":preload("res://assets/audio/GridClick.mp3"),
	"win": preload("res://assets/audio/Finish.wav")
	
}

const BUS_NAME := "SFX"
const POOL_SIZE := 8  

var _players := []
var _next_player := 0


func _ready() -> void:
	_create_bus_if_missing()
	for i in range(POOL_SIZE):
		var player := AudioStreamPlayer.new()
		player.bus = BUS_NAME
		add_child(player)
		_players.append(player)



func play_sfx(sfx_name: String, random_pitch: float = 0.0) -> void:
	if not SFX.has(sfx_name):
		push_warning("AudioManager: unknown sound '%s'" % sfx_name)
		return
	var player: AudioStreamPlayer = _get_player()
	player.stream = SFX[sfx_name]
	player.pitch_scale = 1.0 + rand_range(-random_pitch, random_pitch)
	player.play()


func set_sfx_volume(volume: float) -> void:
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index(BUS_NAME), linear2db(clamp(volume, 0.0, 1.0)))


func set_muted(muted: bool) -> void:
	AudioServer.set_bus_mute(AudioServer.get_bus_index(BUS_NAME), muted)


func is_muted() -> bool:
	return AudioServer.is_bus_mute(AudioServer.get_bus_index(BUS_NAME))


func _get_player() -> AudioStreamPlayer:
	for player in _players:
		if not player.playing:
			return player
	var player: AudioStreamPlayer = _players[_next_player]
	_next_player = (_next_player + 1) % _players.size()
	return player


func _create_bus_if_missing() -> void:
	if AudioServer.get_bus_index(BUS_NAME) != -1:
		return
	AudioServer.add_bus()
	var index := AudioServer.bus_count - 1
	AudioServer.set_bus_name(index, BUS_NAME)
	AudioServer.set_bus_send(index, "Master")
