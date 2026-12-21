{ var, config, ... }:{

services.greetd = {
  enable = true;
   settings = {
    initial_session = {
      command = "${config.programs.niri.package}/bin/niri-session > /dev/null 2>&1";
      user = var.user;
    };

    default_session = {
      command = "${config.services.greetd.package}/bin/agreety --cmd '${config.programs.niri.package}/bin/niri-session > /dev/null 2>&1'";
      user = "greeter";
    };
  };
};

}
