{ inputs, ... }:
{
  flake-file.inputs = {
    duxGreeter = {
      url = "github:duxlabs-dev/dux-greeter";
    };
  };

  flake.modules.nixos.duxGreeter =
    { config, ... }:
    {
      imports = [
        inputs.duxGreeter.nixosModules.default
      ];

      programs.dms-greeter =
        let
          initial_user = config.services.greetd.settings.initial_session.user;
        in
        {
          enable = true;
          compositor.name = if config.programs.niri.enable then "niri" else "";

          configHome = "/home/${initial_user}";
        };
    };
}
