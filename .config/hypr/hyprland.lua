-- This is an example Hyprland Lua config file.
-- Refer to the wiki for more information.
-- https://wiki.hypr.land/configuring/

-- Please note not all available settings / options are set here.
-- For a full list, see the wiki

-- You can (and should!!) split this configuration into multiple files
-- Create your files separately and then require them like this:
-- require("myColors")

-- Section structure and base settings are based on:
-- https://github.com/hyprwm/Hyprland/blob/main/example/hyprland.lua
-- Personal settings are labelled in their corresponding modules.
local home = os.getenv("HOME")
local active_theme = dofile(home .. "/.config/themes/current/hypr/theme.lua")

require("modules.monitors")
local programs = require("modules.my_programs")
require("modules.autostart")
require("modules.environment_variables")
require("modules.permissions")
require("modules.look_and_feel")(active_theme.overrides)
require("modules.misc")
require("modules.layers")
require("modules.input")
require("modules.keybindings")(programs)
require("modules.windows_and_workspaces")(active_theme.layer_rules)
