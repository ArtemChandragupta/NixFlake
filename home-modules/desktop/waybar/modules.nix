{ pkgs, ...  }:
let
  waybarNiriWindows = pkgs.callPackage ./waybar-niri-windows.nix { };
in {

programs.waybar.settings.mainBar = {
  margin = "5px 10px -4px 10px";
  layer  = "top";

  "hyprland/language" = {
    format-en = "<span color='#98971A'> </span>";
    format-ru = "<span color='#B16286'> </span>";
    on-click  = "rofi-appgrid";
  };

  "niri/language" = {
    format-en = "<span color='#98971A'> </span>";
    format-ru = "<span color='#B16286'> </span>";
    on-click  = "rofi-appgrid";
  };

  "tray" = {
    spacing = 8;
    icons = {
      PortProtonQt = "portproton_tray";
    };
    orders = {
      nm-applet = -3;
      blueman = -2;
      TelegramDesktop = -1;
    };
  };

  "hyprland/workspaces" = {
    disable-scroll = "true";
    all-outputs = "true";
    format   = "{id}: {windows}";
    on-click = "activate";
    window-rewrite-default = "";
    window-rewrite = {
      "title<Yazi:.*>" = "󰇥";
      "class<obsidian>" = "";
      "class<com.github.ztefn.haguichi>" = "";
      "class<draw.io>"  = "󰕣";
      "class<firefox>"     = "󰈹";
      "class<firefox-esr>" = "󰈹";
      "class<discord>"  = "";
      "class<kitty>"    = "";
      "class<mpv>"      = "󰃽";
      "class<neovide>"  = "";
      "class<.blueman-manager-wrapped>" = "";

      "class<org.gnome.Software>" = "󱗼";
      "class<org.gnome.Nautilus>" = "󰪶";
      "class<org.gnome.baobab>"   = "󰙅";
      "class<org.gnome.Papers>"   = "";
      "class<org.gnome.Loupe>"    = "";

      "class<com.moonlight_stream.Moonlight>"= "󰢹";
      "class<Mendeley Reference Manager>" = "";
      "class<de.haeckerfelix.Fragments>"  = "";
      "class<io.github.nokse22.Exhibit>"  = "󰐫";
      "class<com.saivert.pwvucontrol>"    = "󰴸";
      "class<com.usebottles.bottles>" = "";
      "class<steam_proton>"           = "󰊖";
      "class<org.inkscape.Inkscape>"  = "";
      "class<org.telegram.desktop>"   = "";

      "class<libreoffice-writer>"     = "";
      "class<libreoffice-calc>"       = "";
      "class<libreoffice-startcenter>"= "";
      "class<libreoffice-impress>    "= "󰈧";

      "class<org.pwmt.zathura>" = "";
      "class<teams-for-linux>"  = "󰊻";
      "class<dosbox-staging>"   = "󰚴";
      "class<localsend_app>"    = "󱗿";
      "class<virt-manager>"          = "";
      "class<.virt-manager-wrapped>" = "";
      "class<calc>"     = "󰇃";
      "class<openscad>" = "";
      "class<gnome-disks>" = "󱛟";
    };
  };
  "cffi/niri-windows" = {
    module_path = "${waybarNiriWindows}/lib/waybar-niri-windows.so";
    options = {
      mode = "graphical";
      rules = [
        { icon = "󰇥"; title = "Yazi:.*"; }

        { icon = "󰈹"; app-id = "firefox"; }
        { icon = ""; app-id = "kitty"; }
        { icon = "󰃽"; app-id = "mpv"; }
        { icon = "󰃣"; app-id = "gimp"; }
        { icon = "󱛟"; app-id = "gnome-disks"; }
        { icon = "󰊖"; app-id = "steam_proton"; }
        { icon = "󰌆"; app-id = "AmneziaVPN"; }
        { icon = "󱗿"; app-id = "localsend_app"; }
        { icon = "󰚴"; app-id = "dosbox-staging"; }
        { icon = ""; app-id = "de.haeckerfelix.Fragments"; }
        { icon = "󰴸"; app-id = "com.saivert.pwvucontrol"; }
        { icon = "󰟥"; app-id = "io.github.dp0sk.Crosspipe"; }
        { icon = "󰊖"; app-id = "ru.linux_gaming.PortProtonQt"; }
        { icon = ""; app-id = "org.pwmt.zathura"; }
        { icon = "󰍳"; app-id = "org.prismlauncher.PrismLauncher"; }
        { icon = ""; app-id = "org.telegram.desktop"; }
        { icon = ""; app-id = "org.inkscape.Inkscape"; }

        { icon = "󰪶"; app-id = "org.gnome.Nautilus"; }
        { icon = ""; app-id = "org.gnome.design.IconLibrary"; }
        { icon = "󰙅"; app-id = "org.gnome.baobab"; }
        { icon = ""; app-id = "org.gnome.Papers"; }
        { icon = ""; app-id = "org.gnome.Loupe"; }

        { icon = ""; app-id = "libreoffice-writer"; }
        { icon = ""; app-id = "libreoffice-calc"; }
        { icon = ""; app-id = "libreoffice-startcenter"; }
        { icon = "󰈧"; app-id = "libreoffice-impress"; }

        # { icon = ""; app-id = ""; }
      ];
    };
  };


  "clock" = {
    tooltip-format = "<tt>{calendar}</tt>";
    format = "{:%H:%M}";
    calendar = {
      mode = "year";
      mode-mon-col = 3;
      on-scroll    = 1;
      format = {
        months = "<span color='#458588'><b>{}</b></span>";
        days   = "<span color='#989899'><b>{}</b></span>";
        weeks  = "<span color='#458588'><b>{}</b></span>";
        today  = "<span color='#cc241d'><b>{}</b></span>";
      };
    };
    on-click = "swaync-client -t -sw";
  };


  "battery" = {
    format = "{capacity}% {time}";
    format-time     = "{H}:{m}";
    tooltip-format  = "{timeTo} {capacity}%";
    format-charging = "{capacity}% {time}";
    format-plugged  = "{capacity}% {time}";
    states = {
      b0 = 0;
      b10 = 10;
      b20 = 20;
      b30 = 30;
      b40 = 40;
      b50 = 50;
      b60 = 60;
      b70 = 70;
      b80 = 80;
      b90 = 90;
      b100 = 100;
    };
  };

  "cpu" = {
    format = "{usage}%";
    on-click = "open-resourceMonitor";
  };
  "temperature" = {
    format = "{temperatureC}°C";
    critical-threshold = 50;
  };
  "memory" = {
    format = "{}%";
  };

  "idle_inhibitor" = {
    format = " ";
  };
  "backlight" = {
    format = "{percent}%";
    states = {
      low = 25;
      medium = 50;
      high = 75;
    };
  };
  "pulseaudio" = {
    format = "{volume}%";
    format-muted = "<span color='#6D5930'>{volume}%</span>";
    states = {
      low = 33;
      medium = 66;
      high = 100;
    };
    on-click = "pwvucontrol";
  };
  "pulseaudio#home" = {
    format = "{volume}%";
    format-muted = "<span color='#6D5930'>{volume}%</span>";
    states = {
      low = 33;
      medium = 66;
      high = 100;
    };
    on-click = "pwvucontrol";
  };
};

}
