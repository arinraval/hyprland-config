-- keybindings

local mainMod = "SUPER" -- Sets "Windows" key as main modifier

hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(mainMod .. " + SHIFT + E", hl.dsp.exec_cmd("code ~/.config/hypr/config/"))
hl.bind(mainMod .. " + SHIFT + w", hl.dsp.exec_cmd("code ~/.config/xplr/init.lua"))

-- Example binds, see https://wiki.hypr.land/Configuring/Basics/Binds/ for more
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(Programs.terminal))
hl.bind(
	mainMod .. " + M",
	hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'")
)
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(Programs.fileManager))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(Programs.menu))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit")) -- dwindle only
hl.bind(
	mainMod .. " + F",
	hl.dsp.window.fullscreen({
		mode = "fullscreen",
		action = "toggle",
	})
)
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("kitty --class xplr -e xplr"))

-- Dock
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("pkill -35 -f nwg-dock-hyprland"))

-- Window switcher
local altReleaseTimer

altReleaseTimer = hl.timer(function()
	if not hl.is_key_down("Alt_L") then
		altReleaseTimer:set_enabled(false)
		hl.exec_cmd("qs ipc call switcher commit")
	end
end, {
	timeout = 20,
	type = "repeat",
})

altReleaseTimer:set_enabled(false)

hl.bind("ALT + Tab", function()
	hl.dispatch(hl.dsp.global("quickshell:switcherNext"))
	altReleaseTimer:set_enabled(true)
end)

hl.bind("ALT + SHIFT + Tab", function()
	hl.dispatch(hl.dsp.global("quickshell:switcherPrevious"))
	altReleaseTimer:set_enabled(true)
end)

hl.bind("ALT + Escape", function()
	altReleaseTimer:set_enabled(false)
	hl.dispatch(hl.dsp.global("quickshell:switcherCancel"))
end)

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
	local key = i % 10 -- 10 maps to key 0
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Audio controls
hl.bind(
	"XF86AudioMute",
	hl.dsp.exec_cmd([[
        wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle &&
        qs ipc call osd trigger volume "$(wpctl get-volume @DEFAULT_AUDIO_SINK@)"
    ]]),
	{ locked = true }
)

hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd([[
        wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%- &&
        qs ipc call osd trigger volume "$(wpctl get-volume @DEFAULT_AUDIO_SINK@)"
    ]]),
	{ locked = true, repeating = true }
)

hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd([[
        wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+ &&
        qs ipc call osd trigger volume "$(wpctl get-volume @DEFAULT_AUDIO_SINK@)"
    ]]),
	{ locked = true, repeating = true }
)

-- Microphone
hl.bind(
	"XF86AudioMicMute",
	hl.dsp.exec_cmd([[
        wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle &&
        qs ipc call osd trigger microphone "$(wpctl get-volume @DEFAULT_AUDIO_SOURCE@)"
    ]]),
	{ locked = true }
)

-- Brightness
hl.bind(
	"XF86MonBrightnessDown",
	hl.dsp.exec_cmd([[
        brightnessctl -c backlight set 5%- &&
        qs ipc call osd trigger brightness "$(brightnessctl -c backlight -m info)"
    ]]),
	{ locked = true, repeating = true }
)

hl.bind(
	"XF86MonBrightnessUp",
	hl.dsp.exec_cmd([[
        brightnessctl -c backlight set 5%+ &&
        qs ipc call osd trigger brightness "$(brightnessctl -c backlight -m info)"
    ]]),
	{ locked = true, repeating = true }
)

-- Caps Lock
hl.bind(
	"Caps_Lock",
	hl.dsp.exec_cmd([[
        qs ipc call osd trigger capslock "$(hyprctl -j devices)"
    ]]),
	{
		release = true,
		non_consuming = true,
		ignore_mods = true,
		locked = true,
	}
)
-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

hl.bind(mainMod .. " + SPACE", hl.dsp.global("quickshell:spotlight"))

-- Screenshots (Change the dir to where you want screenshots to be)
hl.bind(
	"Print",
	hl.dsp.exec_cmd([[
bash -c '
dir="$HOME/pictures/screenshots"
mkdir -p "$dir"

date=$(date +%F)
n=1

while true; do
    file=$(printf "%s/screenshot_%s_%03d.png" "$dir" "$date" "$n")
    [ ! -e "$file" ] && break
    n=$((n + 1))
done

grim -g "$(slurp)" "$file" && wl-copy --type image/png < "$file"
'
]])
)

hl.bind(
	mainMod .. " + Print",
	hl.dsp.exec_cmd([[
bash -c '
dir="$HOME/pictures/screenshots"
mkdir -p "$dir"

date=$(date +%F)
n=1

while true; do
    file=$(printf "%s/screenshot_%s_%03d.png" "$dir" "$date" "$n")
    [ ! -e "$file" ] && break
    n=$((n + 1))
done

grim "$file" && wl-copy --type image/png < "$file"
'
]])
)

-- Power off
hl.bind("SUPER + ESCAPE", hl.dsp.global("quickshell:power"))
