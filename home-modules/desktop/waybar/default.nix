{ var, pkgs, ... }:{

imports = [
  ./modules.nix
];

programs.waybar = {
  enable = true;
  systemd.enable = true;

  # Fix empty clock/calendar tooltip bubble after hovering other tooltips
  # (Waybar PR #5510, merged after 0.16.0).
  package = pkgs.waybar.overrideAttrs (old: {
    patches = (old.patches or [ ]) ++ [ ./fix-calendar-tooltip.patch ];
  });

  settings.mainBar = if var.host == "homePC" then {
    modules-left   = [ "hyprland/language" "tray" "hyprland/workspaces" ];
    modules-center = [ "clock" ];
    modules-right  = [ "cpu" "temperature" "memory" "pulseaudio#home" ];
  } else {
    modules-left   = [
      "hyprland/language"
      "niri/language"
      "tray"
      "hyprland/workspaces"
      "cffi/niri-windows"
    ];
    modules-center = [ "clock" ];
    modules-right  = [ "battery" "cpu" "temperature" "memory" "idle_inhibitor" "backlight" "pulseaudio" ];
  };

  style = ./style.css;
};

}
