set envPath to "export PATH=/opt/homebrew/bin:/usr/local/bin:$PATH; "
try
	set devs to do shell script envPath & "adb devices | awk 'NR>1 && $2==\"device\"' | wc -l | tr -d ' '"
	if devs is "0" then
		display dialog "No Android device found." & return & return & "Plug in the tablet via USB and allow USB debugging." buttons {"OK"} default button 1 with title "Tablet" with icon caution
		return
	end if
	do shell script envPath & "nohup scrcpy --stay-awake > /tmp/scrcpy-launcher.log 2>&1 &"
on error errMsg
	display dialog "scrcpy failed:" & return & errMsg buttons {"OK"} default button 1 with title "Tablet" with icon stop
end try

