-- ~/.config/awesome/ui.lua
local awful = require("awful")
local wibox = require("wibox")
local beautiful = require("beautiful")
local hotkeys_popup = require("awful.hotkeys_popup")
local menubar = require("menubar")
local vars = require("vars") -- Import our vars

-- {{{ Menu
myawesomemenu = {
   { "hotkeys", function() hotkeys_popup.show_help(nil, awful.screen.focused()) end },
   { "manual", vars.terminal .. " -e man awesome" },
   { "edit config", vars.editor_cmd .. " " .. awesome.conffile },
   { "restart", awesome.restart },
   { "quit", function() awesome.quit() end },
}

mymainmenu = awful.menu({ items = { { "awesome", myawesomemenu, beautiful.awesome_icon },
                                    { "open terminal", vars.terminal }
                                  }
                        })

mylauncher = awful.widget.launcher({ image = beautiful.awesome_icon,
                                     menu = mymainmenu })

menubar.utils.terminal = vars.terminal
-- }}}

-- {{{ Tag layout
tag.connect_signal("request::default_layouts", function()
    -- **CHỈ DÙNG TILE LAYOUTS, LOẠI BỎ FLOATING**
    awful.layout.append_default_layouts({
        -- awful.layout.suit.floating, -- LOẠI BỎ FLOAT
        awful.layout.suit.tile,       -- ĐẶT TILE LÀM MẶC ĐỊNH (index 1)
        awful.layout.suit.tile.left,
        awful.layout.suit.tile.bottom,
        awful.layout.suit.tile.top,
        awful.layout.suit.fair,
        awful.layout.suit.fair.horizontal,
        awful.layout.suit.spiral,
        awful.layout.suit.spiral.dwindle,
        awful.layout.suit.max,
        awful.layout.suit.max.fullscreen,
        awful.layout.suit.magnifier,
        awful.layout.suit.corner.nw,
    })
end)
-- }}}

-- {{{ Wallpaper
screen.connect_signal("request::wallpaper", function(s)
    awful.wallpaper {
        screen = s,
        widget = {
            {
                image     = "",
                upscale   = true,
                downscale = true,
                widget    = wibox.widget.imagebox,
            },
            valign = "center",
            halign = "center",
            tiled  = false,
            widget = wibox.container.tile,
        }
    }
end)
-- }}}

-- {{{ Desktop Decoration (Clean for Eww)

screen.connect_signal("request::desktop_decoration", function(s)
    -- Mỗi màn hình sẽ khởi tạo 9 tags.
    -- Bằng cách đặt layouts[2] là layout mặc định, chúng ta sẽ dùng TILE.
    -- (Layouts[1] là Floating đã bị xóa, nên layouts[2] (Tile) sẽ thành layouts[1] mới)
    awful.tag({ "1", "2", "3", "4", "5", "6", "7", "8", "9" }, s, awful.layout.layouts[1])

    -- **Tất cả các widget của Wibar đã được loại bỏ để nhường chỗ cho Eww.**
end)
-- }}}
