{ pkgs, ...}:
let
  open-clip = pkgs.writers.writeNuBin "open-clip"
    "kitty -o font_size=15 -o background_opacity=0.95 --class clipse -e 'clipse'";
in{

home.packages = [
  pkgs.wl-clipboard
  open-clip
];

services.clipse = {
  enable = true;
  settings = {
    imageDisplay.type = "kitty";
    keyBindings = {
      preview = "tab";
      togglePinned = "space";
    };
  };
  theme = {
    DimmedDesc         = "#928374";
    DimmedTitle        = "#928374";
    DividerDot         = "#b8bb26";
    HelpDesc           = "#555555";
    HelpKey            = "#b8bb26";
    NormalDesc         = "#444444";
    NormalTitle        = "#989899";
    PageActiveDot      = "#b8bb26";
    PageInactiveDot    = "#555555";
    PreviewBorder      = "#458588";
    PreviewedText      = "#989899";
    SelectedDesc       = "#555555";
    SelectedDescBorder = "#458588";
    SelectedTitle      = "#458588";
    StatusMsg          = "#cc241d";
    TitleFore          = "#b8bb26";
    TitleInfo          = "#555555";
    useCustom          = true;
  };
};

}
