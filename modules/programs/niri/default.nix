{ inputs, ... }:
{
  flake-file.inputs.niri = {
    url = "github:epireyn/niri-flake";
    inputs.niri-unstable.follows = "niri-unstable";
  };
  flake-file.inputs.niri-unstable.url =  "github:niri-wm/niri";

  flake.modules.nixos.niri =
    { pkgs, ... }:
    {
      # imports = [
      #   inputs.niri.nixosModules.niri
      # ];

      nixpkgs.overlays = [
        inputs.niri.overlays.niri
      ];
      
      programs.niri.package = pkgs.niri-unstable;

      systemd.user.services.niri-flake-polkit.enable = false;

      programs.niri = {
        enable = true;
      };

      programs.gnome-terminal.enable = false;
      environment.gnome.excludePackages = with pkgs; [
        gnome-console
      ];

      services.gnome = {
        core-apps.enable = true;
      };

      environment.systemPackages = with pkgs; [
        xwayland-satellite
        image-roll

        gsettings-desktop-schemas
        gsettings-qt
      ];

      xdg = {
        mime = {
          enable = true;
          defaultApplications = {
            "inode/directory" = "dev.duxlabs.files.desktop";
          };
        };
       };

       environment.sessionVariables = {
        NIXOS_OZONE_WL = "1";
        SDL_VIDEODRIVER = "wayland";
      };
    };

  flake.modules.homeManager.niri =
    {
      pkgs,
      osConfig,
      lib,
      ...
    }:
    {
      imports = [
        inputs.niri.homeModules.niri
      ];

      home.packages = with pkgs; [
        jq # needed for Artemis. Not bad to have around
        brightnessctl
      ];

      programs.niri.settings = lib.recursiveUpdate (
        import ./_${osConfig.networking.hostName}.nix
      ) (
        import ./_commonConfig.nix
      );

      home.pointerCursor = {
        enable = true;
        gtk.enable = true;
        x11.enable = true;
        hyprcursor.enable = true;
        package = pkgs.vimix-cursors;
        # [
        # graphite-cursors
        # layan-cursors
        # lyra-cursors   # LyraS-cursors"
        # vimix-cursors
        # afterglow-cursors-recolored
        # ];

        name = "Vimix-cursors";
        size = 36;
      };
      home.sessionVariables.XCURSOR_SIZE = 36;
    };
}
