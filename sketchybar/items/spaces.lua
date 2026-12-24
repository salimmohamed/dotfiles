local colors = require("colors")
local settings = require("settings")
local app_icons = require("helpers.app_icons")
local custom_icons = require("helpers.app_icons_custom")

local spaces = {}
local space_ids = { "1", "2", "3", "4", "C", "S" }

-- Theme colors matched to workspace identity
local space_colors = {
  ["1"] = colors.blue,      -- terminal (Ghostty)
  ["2"] = colors.green,     -- browsers
  ["3"] = colors.magenta,   -- notes (Obsidian)
  ["4"] = colors.yellow,    -- messaging
  ["C"] = colors.blue,      -- code (VS Code blue)
  ["S"] = colors.green,     -- spotify green
}

local function get_icon(app)
  return custom_icons[app] or app_icons[app] or app_icons["Default"] or ":default:"
end

-- Create space items
for _, i in ipairs(space_ids) do
  local space = sbar.add("item", "space." .. i, {
    icon = {
      font = { family = settings.font.text, size = 13.0 },
      string = i,
      padding_left = 8,
      padding_right = 2,
      color = colors.grey,
      highlight_color = space_colors[i],
    },
    label = {
      font = "sketchybar-app-font:Regular:16.0",
      string = "",
      padding_left = 6,
      padding_right = 8,
      color = colors.grey,
      highlight_color = space_colors[i],
      y_offset = -1,
    },
    padding_right = 2,
    padding_left = 2,
    background = {
      color = colors.transparent,
      border_width = 0,
      height = 26,
      corner_radius = 8,
    },
    drawing = false,
  })

  spaces[i] = space

  space:subscribe("mouse.clicked", function(env)
    sbar.exec("aerospace workspace " .. i)
  end)

  space:subscribe("mouse.entered", function(env)
    sbar.animate("tanh", 20, function()
      space:set({
        icon = { color = space_colors[i] },
        label = { color = space_colors[i] },
        background = { color = colors.bg1 },
      })
    end)
  end)

  space:subscribe("mouse.exited", function(env)
    local focused = space:query().label.highlight == "on"
    sbar.animate("tanh", 20, function()
      space:set({
        icon = { color = focused and space_colors[i] or colors.grey },
        label = { color = focused and space_colors[i] or colors.grey },
        background = {
          color = focused and colors.bg1 or colors.transparent,
        },
      })
    end)
  end)
end

local function draw_space(workspace_id, icons, is_focused)
  local has_windows = icons ~= nil

  spaces[workspace_id]:set({
    drawing = has_windows or is_focused,
    icon = {
      highlight = is_focused,
      color = is_focused and space_colors[workspace_id] or colors.grey,
    },
    label = {
      string = has_windows and table.concat(icons, " ") or "—",
      highlight = is_focused,
      color = is_focused and space_colors[workspace_id] or colors.grey,
    },
    background = {
      color = is_focused and colors.bg1 or colors.transparent,
    },
  })
end

-- One query for every window, grouped here, instead of one aerospace call per workspace
local function update_spaces(focused)
  sbar.exec("aerospace list-windows --all --format '%{workspace}|%{app-name}'", function(windows)
    local icons = {}
    for workspace_id, app in windows:gmatch("([^|\r\n]+)|([^\r\n]+)") do
      app = app:match("^%s*(.-)%s*$") -- trim whitespace
      if app ~= "" then
        icons[workspace_id] = icons[workspace_id] or {}
        table.insert(icons[workspace_id], get_icon(app))
      end
    end
    for _, id in ipairs(space_ids) do
      draw_space(id, icons[id], id == focused)
    end
  end)
end

local function update_all_spaces()
  sbar.exec("aerospace list-workspaces --focused", function(focused)
    update_spaces(focused:match("^%s*(.-)%s*$"))
  end)
end

-- Hidden item to receive events
local space_observer = sbar.add("item", "space_observer", {
  drawing = false,
  updates = true,
})

space_observer:subscribe("aerospace_workspace_change", function(env)
  update_spaces(env.FOCUSED_WORKSPACE)
end)

space_observer:subscribe("front_app_switched", function(env)
  update_all_spaces()
end)

-- Initial load
update_all_spaces()
