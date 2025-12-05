-- ~/.config/awesome/rc.lua
-- awesome_mode: api-level=4:screen=on

-- If LuaRocks is installed, make sure that packages installed through it are
-- found (e.g. lgi). If LuaRocks is not installed, do nothing.
pcall(require, "luarocks.loader")

-- Standard awesome library
local gears = require("gears")
local awful = require("awful") -- Need awful for spawning Eww
local beautiful = require("beautiful")
local naughty = require("naughty")

-- ... (Error handling section remains the same)

-- {{{ Main Setup
-- 1. Initialize Theme
beautiful.init(gears.filesystem.get_configuration_dir() .. "themes/gruvbox_mat_dark_soft.lua") 
-- 2. Load UI (Layouts, Menu, Wallpaper)
require("ui")

-- 3. Load Keys (Keybindings and Mouse bindings)
require("keys")

-- 4. Load Rules (Window rules, Titlebars, Notification rules)
require("rules")

-- 5. Notification display handling
naughty.connect_signal("request::display", function(n)
    naughty.layout.box { notification = n }
end)
-- }}}

-- {{{ Autostart (Eww Spawn)
-- Yeet the AwesomeWM bar and start Eww!
-- IMPORTANT: Replace 'bar' with the name of your main Eww widget/window if it's different.
awful.spawn.with_shell("polybar &")

-- You might also want to spawn a compositor here if your Eww config uses transparency:
-- awful.spawn.with_shell("picom &")
-- }}}
