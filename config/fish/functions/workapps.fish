function __workapps_window_ids --argument-names bundle_id
    aerospace list-windows --monitor all --app-bundle-id "$bundle_id" --format '%{window-id}' 2>/dev/null
end

function __workapps_wait_for_new_window --argument-names bundle_id
    set -l before_ids $argv[2..-1]
    set -l current_ids

    for attempt in (seq 1 50)
        set current_ids (__workapps_window_ids "$bundle_id")

        for id in $current_ids
            if not contains -- "$id" $before_ids
                printf '%s\n' "$id"
                return 0
            end
        end

        sleep 0.2
    end

    if test (count $current_ids) -gt 0
        printf '%s\n' "$current_ids[-1]"
        return 0
    end

    return 1
end

function __workapps_move_to_workspace --argument-names window_id workspace
    aerospace move-node-to-workspace --window-id "$window_id" "$workspace" >/dev/null 2>&1
end

function __workapps_focus_workspace --argument-names workspace
    aerospace workspace "$workspace" >/dev/null 2>&1
end

function __workapps_launch --argument-names bundle_id
    set -l launch_cmd $argv[2..-1]
    set -l before_ids (__workapps_window_ids "$bundle_id")

    $launch_cmd >/dev/null 2>&1 &
    disown

    __workapps_wait_for_new_window "$bundle_id" $before_ids
end

function workapps -d "Launch and arrange work apps in AeroSpace"
    if not command -q aerospace
        printf 'aerospace is not installed or not on PATH\n' >&2
        return 1
    end

    set -l brave_bundle_id "com.brave.Browser"
    set -l nts_bundle_id "com.brave.Browser.app.pcoaoocapbafphhejdmkoihcgbnccfia"
    set -l slack_bundle_id "com.tinyspeck.slackmacgap"
    set -l brave_binary "/Applications/Brave Browser.app/Contents/MacOS/Brave Browser"

    set -l redhwan_profile Default
    set -l insights_profile "Profile 3"

    set -l kitty_window_id (aerospace list-windows --focused --format '%{window-id}' 2>/dev/null)
    if test -z "$kitty_window_id"
        printf 'no focused window found; run this from the Kitty window you want on workspace 2\n' >&2
        return 1
    end

    if not test -x "$brave_binary"
        printf 'Brave binary not found at %s\n' "$brave_binary" >&2
        return 1
    end

    __workapps_move_to_workspace "$kitty_window_id" 2

    set -l nts_window_id (__workapps_launch "$nts_bundle_id" open -b "$nts_bundle_id")
    if test -z "$nts_window_id"
        printf 'failed to open NTS window\n' >&2
        return 1
    end
    __workapps_move_to_workspace "$nts_window_id" 1

    set -l redhwan_window_id (__workapps_launch "$brave_bundle_id" "$brave_binary" "--profile-directory=$redhwan_profile" --new-window about:blank)
    if test -z "$redhwan_window_id"
        printf 'failed to open Brave Redhwan window\n' >&2
        return 1
    end
    __workapps_move_to_workspace "$redhwan_window_id" 1

    __workapps_focus_workspace 1
    aerospace focus --window-id "$nts_window_id"
    aerospace layout tiles horizontal
    aerospace focus --window-id "$redhwan_window_id"
    aerospace move right

    set -l insights_window_id (__workapps_launch "$brave_bundle_id" "$brave_binary" "--profile-directory=$insights_profile" --new-window about:blank)
    if test -z "$insights_window_id"
        printf 'failed to open Brave Insights window\n' >&2
        return 1
    end
    __workapps_move_to_workspace "$insights_window_id" 2

    __workapps_focus_workspace 2
    aerospace focus --window-id "$kitty_window_id"
    aerospace layout tiles horizontal
    aerospace focus --window-id "$insights_window_id"
    aerospace move right

    set -l slack_window_id (__workapps_launch "$slack_bundle_id" open -a Slack)
    if test -z "$slack_window_id"
        printf 'failed to open Slack window\n' >&2
        return 1
    end
    __workapps_move_to_workspace "$slack_window_id" 3

    __workapps_focus_workspace 2
    aerospace focus --window-id "$kitty_window_id"
end
