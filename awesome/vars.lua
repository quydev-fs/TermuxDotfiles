
local _M = {}

_M.terminal = "kitty"
_M.editor = os.getenv("EDITOR") or "nano"
_M.editor_cmd = _M.terminal .. " -e " .. _M.editor
_M.modkey = "Mod1" -- Mod1 is what termux have, no cap!

return _M
