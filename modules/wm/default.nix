{

imports = [
  ./dm.nix
  # ./hyprland.nix
  ./niri.nix
];

programs.dconf.enable = true;
services.dbus.enable  = true;

# for hyprlock
security.pam.services.hyprlock = { };
services.logind.settings.Login = {
  HandleLidSwitch = "ignore";
  HandleLidSwitchExternalPower = "ignore";
};

}
