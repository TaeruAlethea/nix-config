{
  currentThemeName = "dynamic";
  radiusStrength = 38;
  clockFormat = "24h";
  motionDuration = 0;
  dockConfigs = [
    {
      id = "dock";
      name = "Dock";
      enabled = false;
      screenPreferences = [
        "all"
      ];
      showOnLastDisplay = true;
      position = 1;
      mode = "compact";
      middleClickAction = "close";
      taskbarAlign = "center";
      widgetExpansion = "popout";
      iconSize = 40;
      spacing = 4;
      itemSpacing = 4;
      margin = 0;
      notch = false;
      bottomGap = 0;
      transparency = 1;
      followInterfaceStyle = true;
      autoHide = false;
      smartAutoHide = false;
      useOverlayLayer = false;
      editOnRightClick = false;
      showEditWidgetsInContextMenu = true;
      showOnFullscreen = false;
      openOnOverview = false;
      groupByApp = false;
      separatePinnedAndRunningApps = false;
      showRunningApps = true;
      restoreSpecialWorkspaceOnClick = false;
      isolateDisplays = false;
      indicatorStyle = "circle";
      borderEnabled = false;
      borderColor = "surfaceText";
      borderOpacity = 1;
      borderThickness = 1;
      launcherEnabled = false;
      launcherLogoMode = "apps";
      launcherLogoCustomPath = "";
      launcherLogoColorOverride = "";
      launcherLogoSizeOffset = 0;
      launcherLogoBrightness = 0.5;
      launcherLogoContrast = 1;
      maxVisibleApps = 0;
      maxVisibleRunningApps = 0;
      showOverflowBadge = true;
      showTrash = false;
      trashFileManager = "default";
      trashCustomCommand = "";
      magnification = false;
      magnificationScale = 130;
      magnificationProfile = "parabolic";
      magnificationExpand = false;
      order = [ ];
      widgets = [
        {
          id = "dock_launcher";
          widgetId = "dockLauncher";
          enabled = true;
        }
        {
          id = "dock_apps";
          widgetId = "appsDock";
          enabled = true;
        }
        {
          id = "dock_trash";
          widgetId = "dockTrash";
          enabled = true;
        }
      ];
    }
  ];
  currentThemeCategory = "dynamic";
  dmsWindowsFloatingSeeded = [
    "niri"
  ];
  calendarBackend = "dankcal";
  barElevationEnabled = false;
  blurredWallpaperLayer = true;
  blurWallpaperOnOverview = true;
  appIdSubstitutions = [
    {
      pattern = "Spotify";
      replacement = "spotify";
      type = "exact";
    }
    {
      pattern = "beepertexts";
      replacement = "beeper";
      type = "exact";
    }
    {
      pattern = "home assistant desktop";
      replacement = "homeassistant-desktop";
      type = "exact";
    }
    {
      pattern = "com.transmissionbt.transmission";
      replacement = "transmission-gtk";
      type = "contains";
    }
    {
      pattern = "^steam_app_(d+)$";
      replacement = "steam_icon_$1";
      type = "regex";
    }
  ];
  cursorSettings = {
    dwl = {
      cursorHideTimeout = 0;
    };
    hyprland = {
      hideOnKeyPress = false;
      hideOnTouch = false;
      inactiveTimeout = 0;
    };
    niri = {
      hideAfterInactiveMs = 0;
      hideWhenTyping = false;
    };
    size = 24;
    theme = "System Default";
  };
  matugenTemplateNeovim = true;
  osdPosition = 4;
  osdMediaPlaybackEnabled = true;
  barConfigs = [
    {
      attachToScreenEdge = false;
      autoHide = false;
      autoHideDelay = 250;
      borderColor = "surfaceText";
      borderEnabled = false;
      borderOpacity = 1;
      borderThickness = 1;
      bottomGap = 0;
      centerWidgets = [
        {
          enabled = true;
          id = "music";
          mediaSize = 3;
        }
        {
          clockCompactMode = false;
          enabled = true;
          id = "clock";
        }
        "weather"
        {
          enabled = true;
          id = "dankPomodoroTimer";
        }
        {
          enabled = true;
          id = "dankKDEConnect";
        }
      ];
      enabled = true;
      fontScale = 1;
      gothCornerRadiusOverride = false;
      gothCornerRadiusValue = 12;
      gothCornersEnabled = false;
      id = "default";
      innerPadding = 4;
      island = true;
      islandFloating = false;
      islandHighContrast = true;
      islandPalette = "default";
      islandSatelliteBackground = false;
      islandUseOverlayLayer = false;
      leftWidgets = [
        "launcherButton"
        "workspaceSwitcher"
        "focusedWindow"
      ];
      name = "Main Bar";
      noBackground = false;
      openOnOverview = false;
      popupGapsAuto = true;
      popupGapsManual = 4;
      position = 0;
      rightWidgets = [
        "systemTray"
        {
          enabled = true;
          id = "spacer";
          size = 20;
        }
        "notificationButton"
        "clipboard"
        {
          enabled = true;
          id = "networkIndicator";
        }
        {
          enabled = true;
          id = "sysmon";
          popout = "processes";
          metrics = [
            {
              device = "cpu";
              vals = [
                "usage"
              ];
              graph = false;
              on = true;
            }
            {
              device = "gpu:0000:09:00.0";
              vals = [
                "usage"
              ];
              graph = false;
              on = true;
            }
            {
              device = "memory";
              vals = [
                "used"
              ];
              graph = false;
              on = true;
            }
          ];
          separator = "dot";
          style = "graph";
          label = "icon";
          colorMode = "default";
        }
        "battery"
        "controlCenterButton"
      ];
      screenPreferences = [
        {
          model = "CU34G4";
          name = "DP-3";
        }
      ];
      shadowIntensity = 0;
      showOnLastDisplay = false;
      spacing = 4;
      squareCorners = false;
      transparency = 0.5;
      visible = true;
      widgetOutlineEnabled = false;
      widgetTransparency = 0.5;
      followInterfaceStyle = false;
      widgetFollowInterfaceStyle = false;
    }
  ];
  builtInPluginSettings = {
    dms_clipboard_search = {
      trigger = "cb";
    };
    dms_power = {
      trigger = "pw";
    };
    dms_qr_generator = {
      trigger = "qrg";
    };
    dms_settings_search = {
      trigger = "?";
    };
  };
  configVersion = 52;
}
