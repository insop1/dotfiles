local settings = {
  -- Applications
  terminal = "footclient",
  fileManager1 = "footclient -e yazi",
  fileManager2 = "dolphin",
  launcher = "fuzzel",

  -- System
  taskBar = "waybar",
  wallpaper = "awww-daemon",
  notifier = "mako",
  polkit = "systemctl --user start hyprpolkitagent",

  -- General
  editor = "nvim",
  mainMod = "SUPER",
  layout = "scrolling",

  -- Shell, leave empty if not using
  shell = "noctalia",
}

-- Adjust if you are using shell's stuff
if settings.shell and settings.shell ~= "" then
  settings.taskBar = ""
  settings.wallpaper = ""
  settings.notifier = ""
  settings.polkit = ""
end

return settings

