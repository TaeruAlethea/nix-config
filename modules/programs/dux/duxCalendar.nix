{ inputs, ... }:
{
  flake-file.inputs = {
    duxCalendar = {
      url = "github:duxlabs-dev/dux-calendar";
    };
  };

  flake.modules.homeManager.duxCalendar =
    { ... }:
    {
      imports = [
        inputs.duxCalendar.homeModules.default
      ];

      programs.dank-calendar = {
        enable = true;
        systemd.enable = true;
      };
    };
}
