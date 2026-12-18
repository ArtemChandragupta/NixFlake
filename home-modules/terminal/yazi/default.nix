{ pkgs, ... }:{

imports = [
  # ./noicons.nix
  ./icons.nix
  ./keymap.nix
  ./opener.nix
  ./plugins.nix
  ./theme.nix
];

home.packages = [ pkgs.ouch ];

programs.zoxide.enable = true;

programs.yazi = {
  enable = true;
  enableNushellIntegration = false; # using custom wrapper

  settings.mgr.linemode = "mtime";
};

}
