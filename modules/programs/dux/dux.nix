{ inputs, ... }:
{
  flake.modules.homeManager.duxShell = {
    imports = with inputs.self.modules.homeManager; [
      duxModularShell
      duxCalendar
      duxFiles
    ];
  };
}
