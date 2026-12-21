{ pkgs, var, ... }:{

services.hypridle.enable = if var.host == "ThinkBook13s" then true else false;
programs.hyprlock.enable = true;

# to prevent suspending before locking
home.packages = [
  (pkgs.writeShellScriptBin "lock-and-suspend" ''
    set -eu

    session_id="$XDG_SESSION_ID"
    if [ -z "$session_id" ]; then
      session_id="$(loginctl show-user "$(id -un)" -p Display --value)"
    fi

    if ! pidof hyprlock >/dev/null 2>&1; then
      hyprlock >/dev/null 2>&1 &
    fi

    i=0
    while [ "$(loginctl show-session "$session_id" -p LockedHint --value 2>/dev/null || true)" != "yes" ]; do
      i=$((i + 1))
      if [ "$i" -ge 50 ]; then
        echo "lock-and-suspend: hyprlock did not lock within 5s" >&2
        exit 1
      fi
      sleep 0.1
    done

    systemctl suspend
  '')
];

services.hypridle.settings = {
  general = {
    lock_cmd = "pidof hyprlock || hyprlock";
    before_sleep_cmd = "pidof hyprlock || hyprlock";
  };

  listener = [
    {
      timeout = 300;
      on-timeout = "brightnessctl -s set 10";
      on-resume = "brightnessctl -r";
    }
    {
      timeout = 600;
      on-timeout = "loginctl lock-session";
    }
    {
      timeout = 1800;
      on-timeout = "lock-and-suspend";
    }
  ];
};

programs.hyprlock.settings = {
  general = {
    hide_cursor = true;
    immediate_render = false;
    disable_screencopy = true;
  };

  background = [{
    monitor = "";
    color = "rgb(282828)";
    path = toString (pkgs.fetchurl {
      url = "https://github.com/lunik1/nixos-logo-gruvbox-wallpaper/blob/master/png/gruvbox-dark-blue.png?raw=true";
      sha256 = "1jrmdhlcnmqkrdzylpq6kv9m3qsl317af3g66wf9lm3mz6xd6dzs";
    });
  }];

  input-field = [{
    monitor = "";
    size = "300, 50";
    outline_thickness = 0;
    inner_color = "rgb(458588)";
    check_color = "rgb(d79921)";
    font_color  = "rgb(282828)";
    fail_color  = "rgb(cc241d)";
    fade_on_empty = false;
    placeholder_text = ''Password:'';
    dots_spacing = 0.3;
    dots_center = true;
    position = "0, -440";
  }];

  label = [{
    monitor = "";
    text = "$TIME";
    font_size = 50;
    color = "rgb(83a598)";
    position = "0, 440";
    valign = "center";
    halign = "center";
  }];
};

}
