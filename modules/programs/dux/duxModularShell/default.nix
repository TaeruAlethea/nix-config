{ inputs, ... }:
{
  flake-file.inputs = {
    duxModularShell = {
      url = "github:duxlabs-dev/dux-shell";
    };
    dms-plugin-registry = {
      url = "github:duxlabs-dev/dux-plugin-registry";
    };
    duxCalendar = {
      url = "github:duxlabs-dev/dux-calendar";
    };

    matugen = {
      url = "github:/InioX/Matugen";
      # If you need a specific version:
      # ref = "refs/tags/matugen-v0.10.0";
    };
  };

  flake.modules.homeManager.dankMaterialShell =
    {
      pkgs,
      osConfig,
      ...
    }:
    {
      imports = [
        inputs.duxModularShell.homeModules.dank-material-shell
        inputs.duxModularShell.homeModules.niri
        inputs.duxCalendar.homeModules.default
        inputs.dms-plugin-registry.homeModules.dms-plugin-registry
        inputs.matugen.nixosModules.default
      ];
      
      home.packages = with pkgs; [
        accountsservice
        wl-clipboard
        networkmanager
        power-profiles-daemon
        i2c-tools
        adw-gtk3
        kdePackages.qt6ct
      ];

      programs.dank-calendar = {
        enable = true;
        systemd.enable = true;
      };

      programs.dank-material-shell = {
        enable = true;

        niri = {
          includes = {
            enable = true;
            override = true;
            originalFileName = "hm";
            filesToInclude = [
              "alttab"
              "binds-next"             # Always included first; DMS writes this file itself.
              "binds"
              "colors"
              "cursor"
              "layout"
              "outputs"
              "windowrules"
              "wpblur"
            ];
          };
          # enableKeybinds = true; # Sets static preset keybinds
          # enableSpawn = true; # Auto-start DMS with niri, if enabled
        };

        systemd = {
          enable = true;
          restartIfChanged = true;
        };

        # Core features
        enableSystemMonitoring = true; # System monitoring widgets (dgop)
        enableVPN = true; # VPN management widget
        enableDynamicTheming = true; # Wallpaper-based theming (matugen)
        enableAudioWavelength = true; # Audio visualizer (cava)
        enableCalendarEvents = true; # Calendar integration (khal)
        enableClipboardPaste = true; # Pasting items from the clipboard (wtype)

        settings = import ./_${osConfig.networking.hostName}.nix;

        plugins = {
          # Add plugin-specific settingsi
          dankPomodoroTimer.enable = true;
          dankKDEConnect.enable = true;
          dankRazer.enable = true;
          dankObsidian.enable = true;
          activateLinux.enable = true;
          networkIndicator.enable = true;
        };
      };

      qt.platformTheme = "qt6ct";

      home.sessionVariables = {
        QT_QPA_PLATFORMTHEME = "qt6ct";
        QT_QPA_PLATFORMTHEME_QT6 = "qt6ct";
      };
    };
}
