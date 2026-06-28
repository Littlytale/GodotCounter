extends Node2D

const release_date_dict = {"year": 2026, "month": 9, "day": 30, "hour": 16, "minute": 0, "second": 0}
var release_date_unix = Time.get_unix_time_from_datetime_dict(release_date_dict) - 7200

var total_time_to_release

@onready var audioPlayer = $AudioStreamPlayer
const alarmTimeForTInMin = 5 # Beispiel 20 (zwanzig Minuten vor Countdown Zero) 

var time_to_release_in_millisecond:int
var time_to_release_in_seconds:int
var time_to_release_in_minutes:int
var time_to_release_in_hours:int
var time_to_release_in_days:int

func updateCounter():
	time_to_release_in_seconds = 0
	time_to_release_in_minutes = 0
	time_to_release_in_hours = 0
	time_to_release_in_days = 0
	
	var now_time_unix = Time.get_unix_time_from_system()
	total_time_to_release = release_date_unix - now_time_unix
	var time_to_release = total_time_to_release
	
	const one_day_in_seconds = 24*60*60
	while time_to_release >= one_day_in_seconds:
		time_to_release_in_days += 1 
		time_to_release -= one_day_in_seconds
	
	while time_to_release <= -one_day_in_seconds:
		time_to_release_in_days += -1 
		time_to_release += one_day_in_seconds
	
	const one_hour_in_seconds = 60*60
	while time_to_release >= one_hour_in_seconds :
		time_to_release_in_hours += 1 
		time_to_release -= one_hour_in_seconds
		
	while time_to_release <= -one_hour_in_seconds:
		time_to_release_in_hours += -1 
		time_to_release += one_hour_in_seconds
	
	const one_minutes_in_seconds = 60
	while time_to_release >= one_minutes_in_seconds:
		time_to_release_in_minutes += 1 
		time_to_release -= one_minutes_in_seconds

	while time_to_release <= -one_minutes_in_seconds:
		time_to_release_in_minutes += -1 
		time_to_release += one_minutes_in_seconds

	time_to_release_in_seconds = time_to_release
	
	
	$Camera2D/Control/Counter.set_text(str("%02d" % time_to_release_in_days, ":", "%02d" % time_to_release_in_hours, ":", "%02d" % time_to_release_in_minutes, ":", "%02d" % time_to_release_in_seconds))

var alreadyRinged = false
func alarm():
	if alreadyRinged == true: return
	if (total_time_to_release/60) <= alarmTimeForTInMin:
		audioPlayer.play()
		alreadyRinged = true

func _process(_delta) -> void:
	updateCounter()
	
	# Überschreibt Alarm
	if alreadyRinged == true: return
	audioPlayer.play()
	alreadyRinged = true
