{ inputs, ... }:
{
  flake-file.inputs = {
    duxFiles = {
      url = "github:duxlabs-dev/dux-files";
    };
  };

  flake.modules.homeManager.duxFiles =
    { pkgs, ... }:
    {
      imports = [
        inputs.duxFiles.homeModules.default
      ];

      programs.dux-files = {
        enable = true;

        # Keep a resident instance so windows open fast and the portal answers at once
        systemd = {
          enable = true;
          target = "graphical-session.target";
          restartIfChanged = true;
        };

        # Serve other apps' open and save dialogs
        portal = {
          enable = true; # register the dfiles backend with xdg-desktop-portal
          preferred = true; # prefer it for org.freedesktop.impl.portal.FileChooser
        };
      };

      home.packages = with pkgs; [
        bubblewrap
        ffmpegthumbnailer
        poppler
      ];

      # xdg = {
      #   mime = {
      #     enable = true;
      #     defaultApplications = {
      #       "inode/directory" = "dev.duxlabs.files.desktop";
      #     };
      #   };
      # };
    };
}
