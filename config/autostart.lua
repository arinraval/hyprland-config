-- Autostart programs hyprland will use
local wallpaper = os.getenv("HOME") .. "/pictures/wallpaper.svg"

hl.on("hyprland.start", function()
	hl.exec_cmd("qs")
	hl.exec_cmd("hyprpaper")
	hl.exec_cmd("sh -c 'sleep 2 && snappy-switcher --daemon >/dev/null 2>&1'")
	hl.exec_cmd("systemctl --user start hyprpolkitagent")
end)
