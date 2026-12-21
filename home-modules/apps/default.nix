{ pkgs, ... }:{

imports = [
  ./firefox
  ./swayimg

  ./games.nix
  ./mpv.nix
  ./zathura.nix
];

home.packages = with pkgs; [
  loupe              # Gnome photo
  papers             # Gnome pdf
  baobab             # Gnome disk analizer
  nautilus           # Gnome file manager
  snapshot           # Gnome camera
  gnome-disk-utility # Gnome disk scanner
  refine             # GTK settings - remove buttons
  icon-library

  # hyprpicker 0.4.8 requires ext-image-copy-capture-v1 (added in niri master
  # after 26.04). 0.4.7 still supports zwlr-screencopy used by niri 26.04.
  (pkgs.hyprpicker.overrideAttrs (old: {
    version = "0.4.7";
    src = pkgs.fetchFromGitHub {
      owner = "hyprwm";
      repo = "hyprpicker";
      tag = "v0.4.7";
      hash = "sha256-ABumeksE8Bvtdb6g4vJ2jA9BLlYHnXU86VAuKJhBPoY=";
    };
  }))
  opencode

  fragments
  file-roller

  telegram-desktop

  libreoffice
  zola
  # mendeley

  inkscape
  gimp
  # drawio
  dosbox-staging
];

}
