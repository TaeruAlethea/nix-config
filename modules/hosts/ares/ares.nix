{ inputs, ... }:
{
  flake.nixosConfigurations.ares = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      {
        networking = {
          hostName = "ares";
          networkmanager.enable = true;
        };

        imports = with inputs.self.modules.nixos; [
          system_base
          hardware_ares

          user_astraeaf

          window-manager
          audio
          powerManagement

          communications
          terminal
          septabee_daw
        ];
      }
    ];
  };
}
