-- Optional Oxidization compositor preset for Lua-based Omarchy.
-- Git-installed themes cannot supply executable Lua automatically, so copy this
-- module into ~/.config/hypr/ and require it from hypr/looknfeel.lua.
local theme_file = io.open(os.getenv("HOME") .. "/.local/state/omarchy/current/theme.name", "r")
if not theme_file then
  return
end

local theme_name = theme_file:read("*l")
theme_file:close()
if theme_name ~= "oxidization" then
  return
end

hl.config({
  general = {
    -- Let the focused shadow provide the visual cue without a hard outline.
    border_size = 0,
  },
  decoration = {
    -- Existing per-application opacity rules may make inactive windows subtler.
    inactive_opacity = 0.88,
    shadow = {
      enabled = true,
      range = 9,
      render_power = 3,
      -- GitHub Linguist's Rust color (#dea584) at roughly 33% opacity.
      color = "rgba(dea58455)",
      color_inactive = "rgba(00000000)",
    },
  },
})
