#!/system/bin/sh
export PATH=/system/bin:/system/xbin:/vendor/bin:/data/adb/ap/bin:/data/adb/ksu/bin:/data/adb/magisk:$PATH

(
until [ "$(getprop sys.boot_completed)" = "1" ]; do
    sleep 5
done

sleep 15

GSA_PKG="com.google.android.googlequicksearchbox"
GSA_VIS="com.google.android.googlequicksearchbox/com.google.android.voiceinteraction.GsaVoiceInteractionService"
WAS_KILLED=0

cmd role add-role-holder android.app.role.ASSISTANT "$GSA_PKG" 0 >/dev/null 2>&1
settings put secure voice_interaction_service "$GSA_VIS"
settings put secure assistant "$GSA_VIS"

logcat -b events -T 1 -v brief wm_on_resume_called:I wm_task_removed:I *:S | while read -r line; do
    case "$line" in
        *"wm_on_resume_called"*"InCallActivity"*|*"wm_on_resume_called"*"VoipActivity"*|*"wm_on_resume_called"*"VoIP"*)
            if [ "$WAS_KILLED" -eq 0 ]; then
                cmd role remove-role-holder android.app.role.ASSISTANT "$GSA_PKG" 0 >/dev/null 2>&1
                am force-stop "$GSA_PKG"
                WAS_KILLED=1
            fi
            ;;
        *"wm_task_removed"*"InCallActivity"*|*"wm_task_removed"*"VoipActivity"*|*"wm_task_removed"*"VoIP"*)
            if [ "$WAS_KILLED" -eq 1 ]; then
                sleep 2
                cmd role add-role-holder android.app.role.ASSISTANT "$GSA_PKG" 0 >/dev/null 2>&1
                settings put secure voice_interaction_service "$GSA_VIS"
                settings put secure assistant "$GSA_VIS"
                WAS_KILLED=0
            fi
            ;;
    esac
done
) &