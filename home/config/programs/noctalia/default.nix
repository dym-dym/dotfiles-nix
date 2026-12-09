{
  config,
  lib,
  pkgs,
  ...
}: {
  options = {
    noctalia.enable = lib.mkEnableOption "enable noctalia";
  };

  config = lib.mkIf config.noctalia.enable {
    programs.noctalia = {
      enable = true;

      settings = lib.mkDefault (builtins.fromTOML
        ''
          settingsVersion = 59

          [appLauncher]
          autoPasteClipboard = false
          clipboardWatchImageCommand = "wl-paste --type image --watch cliphist store"
          clipboardWatchTextCommand = "wl-paste --type text --watch cliphist store"
          clipboardWrapText = true
          customLaunchPrefix = ""
          customLaunchPrefixEnabled = false
          density = "default"
          enableClipPreview = true
          enableClipboardChips = true
          enableClipboardHistory = false
          enableClipboardSmartIcons = true
          enableSessionSearch = true
          enableSettingsSearch = true
          enableWindowsSearch = true
          iconMode = "tabler"
          ignoreMouseInput = false
          overviewLayer = false
          pinnedApps = []
          position = "center"
          screenshotAnnotationTool = ""
          showCategories = true
          showIconBackground = false
          sortByMostUsed = true
          terminalCommand = "alacritty -e"
          viewMode = "list"

          [audio]
          # mprisBlacklist = []
          # preferredPlayer = ""
          spectrumFrameRate = 30
          spectrumMirrored = true
          visualizerType = "linear"
          volumeFeedback = false
          volumeFeedbackSoundFile = ""
          volumeOverdrive = false
          volumeStep = 5

          [bar]
          autoHideDelay = 400
          autoShowDelay = 150
          backgroundOpacity = 0
          barType = "floating"
          capsuleColorKey = "none"
          capsuleOpacity = 1
          contentPadding = 2
          density = "compact"
          displayMode = "always_visible"
          enableExclusionZoneInset = true
          fontScale = 1
          frameRadius = 12
          frameThickness = 8
          hideOnOverview = false
          marginHorizontal = 4
          marginVertical = 4
          middleClickAction = "none"
          middleClickCommand = ""
          middleClickFollowMouse = false
          monitors = []
          mouseWheelAction = "none"
          mouseWheelWrap = true
          outerCorners = true
          position = "left"
          reverseScroll = false
          rightClickAction = "controlCenter"
          rightClickCommand = ""
          rightClickFollowMouse = true
          screenOverrides = []
          showCapsule = true
          showOnWorkspaceSwitch = true
          showOutline = false
          useSeparateOpacity = true
          widgetSpacing = 6

              [bar.widgets]
              background_opacity = 0.0
              capsule = true
              center = [ "workspaces" ]
              contact_shadow = true
              end = [ "clock", "network", "bluetooth", "volume", "brightness", "battery", "control-center" ]
              position = "left"
              start = [ "launcher", "wallpaper", "tray", "media", "notifications" ]
              widget_spacing = 8

                  [[bar.widgets.left]]
                  colorizeSystemIcon = "none"
                  colorizeSystemText = "none"
                  customIconPath = ""
                  enableColorization = false
                  icon = "rocket"
                  iconColor = "none"
                  id = "Launcher"
                  useDistroLogo = false

                  [[bar.widgets.left]]
                  clockColor = "none"
                  customFont = ""
                  formatHorizontal = "HH:mm ddd, MMM dd"
                  formatVertical = "HH mm - dd MM"
                  id = "Clock"
                  tooltipFormat = "HH:mm ddd, MMM dd"
                  useCustomFont = false

                  [[bar.widgets.left]]
                  compactMode = true
                  diskPath = "/"
                  iconColor = "none"
                  id = "SystemMonitor"
                  showCpuCores = false
                  showCpuFreq = false
                  showCpuTemp = true
                  showCpuUsage = true
                  showDiskAvailable = false
                  showDiskUsage = false
                  showDiskUsageAsPercent = false
                  showGpuTemp = false
                  showLoadAverage = false
                  showMemoryAsPercent = false
                  showMemoryUsage = true
                  showNetworkStats = false
                  showSwapUsage = false
                  textColor = "none"
                  useMonospaceFont = true
                  usePadding = false

                  [[bar.widgets.left]]
                  colorizeIcons = false
                  hideMode = "hidden"
                  id = "ActiveWindow"
                  maxWidth = 145
                  scrollingMode = "hover"
                  showIcon = true
                  showText = true
                  textColor = "none"
                  useFixedWidth = false

                  [[bar.widgets.left]]
                  compactMode = false
                  hideMode = "hidden"
                  hideWhenIdle = false
                  id = "MediaMini"
                  maxWidth = 145
                  panelShowAlbumArt = true
                  scrollingMode = "hover"
                  showAlbumArt = true
                  showArtistFirst = true
                  showProgressRing = true
                  showVisualizer = false
                  textColor = "none"
                  useFixedWidth = false
                  visualizerType = "linear"

                  [[bar.widgets.right]]
                  blacklist = []
                  chevronColor = "none"
                  colorizeIcons = false
                  drawerEnabled = true
                  hidePassive = false
                  id = "Tray"
                  pinned = []

                  [[bar.widgets.right]]
                  hideWhenZero = false
                  hideWhenZeroUnread = false
                  iconColor = "none"
                  id = "NotificationHistory"
                  showUnreadBadge = true
                  unreadBadgeColor = "primary"

                  [[bar.widgets.right]]
                  deviceNativePath = "__default__"
                  displayMode = "graphic-clean"
                  hideIfIdle = false
                  hideIfNotDetected = true
                  id = "Battery"
                  showNoctaliaPerformance = false
                  showPowerProfiles = false

                  [[bar.widgets.right]]
                  displayMode = "onhover"
                  iconColor = "none"
                  id = "Volume"
                  middleClickCommand = "pwvucontrol || pavucontrol"
                  textColor = "none"

                  [[bar.widgets.right]]
                  applyToAllMonitors = false
                  displayMode = "onhover"
                  iconColor = "none"
                  id = "Brightness"
                  textColor = "none"

                  [[bar.widgets.right]]
                  colorizeDistroLogo = false
                  colorizeSystemIcon = "none"
                  colorizeSystemText = "none"
                  customIconPath = ""
                  enableColorization = true
                  icon = "noctalia"
                  id = "ControlCenter"
                  useDistroLogo = true

          [brightness]
          backlightDeviceMappings = []
          brightnessStep = 5
          enableDdcSupport = false
          enforceMinimum = true

          # [[calendar.cards]]
          # enabled = true
          # id = "calendar-header-card"

          [[calendar.cards]]
          enabled = true
          id = "calendar-month-card"

          [[calendar.cards]]
          enabled = true
          id = "weather-card"

          [colorSchemes]
          darkMode = true
          generationMethod = "tonal-spot"
          manualSunrise = "06:30"
          manualSunset = "18:30"
          monitorForColors = ""
          predefinedScheme = "Noctalia (default)"
          schedulingMode = "off"
          syncGsettings = true
          useWallpaperColors = true

          [config]

          [controlCenter]
          diskPath = "/"
          position = "close_to_bar_button"

              [[controlCenter.shortcuts.left]]
              id = "Network"

              [[controlCenter.shortcuts.left]]
              id = "Bluetooth"

              [[controlCenter.shortcuts.left]]
              id = "WallpaperSelector"

              [[controlCenter.shortcuts.left]]
              id = "NoctaliaPerformance"

              [[controlCenter.shortcuts.right]]
              id = "Notifications"

              [[controlCenter.shortcuts.right]]
              id = "PowerProfile"

              [[controlCenter.shortcuts.right]]
              id = "KeepAwake"

              [[controlCenter.shortcuts.right]]
              id = "NightLight"

              [[controlCenter.cards]]
              enabled = true
              id = "profile-card"

              [[controlCenter.cards]]
              enabled = true
              id = "shortcuts-card"

              [[controlCenter.cards]]
              enabled = true
              id = "audio-card"

              [[controlCenter.cards]]
              enabled = false
              id = "brightness-card"

              [[controlCenter.cards]]
              enabled = true
              id = "weather-card"

              [[controlCenter.cards]]
              enabled = true
              id = "media-sysmon-card"

          [desktopWidgets]
          enabled = false
          gridSnap = false
          gridSnapScale = false
          monitorWidgets = []
          overviewEnabled = true

          [dock]
          animationSpeed = 1
          backgroundOpacity = 1
          colorizeIcons = false
          deadOpacity = 0.59999999999999998
          displayMode = "auto_hide"
          dockType = "floating"
          enabled = false
          floatingRatio = 1
          groupApps = false
          groupClickAction = "cycle"
          groupContextMenuMode = "extended"
          groupIndicatorStyle = "dots"
          inactiveIndicators = false
          indicatorColor = "primary"
          indicatorOpacity = 0.59999999999999998
          indicatorThickness = 3
          launcherIcon = ""
          launcherIconColor = "none"
          launcherPosition = "end"
          launcherUseDistroLogo = false
          # monitors = []
          onlySameOutput = true
          pinnedApps = []
          pinnedStatic = false
          position = "bottom"
          showDockIndicator = false
          showLauncherIcon = false
          sitOnFrame = false
          size = 1

          [general]
          allowPanelsOnScreenWithoutBar = true
          allowPasswordWithFprintd = false
          animationDisabled = false
          animationSpeed = 1
          autoStartAuth = false
          avatarImage = "/home/dymdym/.face"
          boxRadiusRatio = 1
          clockFormat = "hh\\nmm"
          clockStyle = "custom"
          compactLockScreen = false
          dimmerOpacity = 0.20000000000000001
          enableBlurBehind = true
          enableLockScreenCountdown = true
          enableLockScreenMediaControls = false
          enableShadows = true
          forceBlackScreenCorners = false
          iRadiusRatio = 1
          language = ""
          lockOnSuspend = true
          lockScreenAnimations = false
          lockScreenBlur = 0
          lockScreenCountdownDuration = 10000
          lockScreenMonitors = []
          lockScreenTint = 0
          passwordChars = false
          radiusRatio = 1
          reverseScroll = false
          scaleRatio = 1
          screenRadiusRatio = 1
          shadowDirection = "bottom_right"
          shadowOffsetX = 2
          shadowOffsetY = 3
          showChangelogOnStartup = true
          showHibernateOnLockScreen = false
          showScreenCorners = false
          showSessionButtonsOnLockScreen = true
          smoothScrollEnabled = true
          telemetryEnabled = false

              [general.keybinds]
              keyDown = [ "Down" ]
              keyEnter = [ "Return", "Enter" ]
              keyEscape = [ "Esc" ]
              keyLeft = [ "Left" ]
              keyRemove = [ "Del" ]
              keyRight = [ "Right" ]
              keyUp = [ "Up" ]

          [hooks]
          colorGeneration = ""
          darkModeChange = ""
          enabled = false
          performanceModeDisabled = ""
          performanceModeEnabled = ""
          screenLock = ""
          screenUnlock = ""
          session = ""
          startup = ""
          wallpaperChange = ""

          [idle]
          customCommands = "[]"
          enabled = false
          fadeDuration = 5
          lockCommand = ""
          lockTimeout = 660
          resumeLockCommand = ""
          resumeScreenOffCommand = ""
          resumeSuspendCommand = ""
          screenOffCommand = ""
          screenOffTimeout = 600
          suspendCommand = ""
          suspendTimeout = 1800

          [location]
          analogClockInCalendar = false
          autoLocate = true 
          firstDayOfWeek = -1
          hideWeatherCityName = false
          hideWeatherTimezone = false
          name = ""
          showCalendarEvents = true
          showCalendarWeather = true
          showWeekNumberInCalendar = false
          use12hourFormat = false
          useFahrenheit = false
          weatherEnabled = true
          weatherShowEffects = true
          weatherTaliaMascotAlways = false

          [network]
          bluetoothAutoConnect = true
          bluetoothDetailsViewMode = "grid"
          bluetoothHideUnnamedDevices = false
          bluetoothRssiPollIntervalMs = 60000
          bluetoothRssiPollingEnabled = false
          disableDiscoverability = false
          networkPanelView = "wifi"
          wifiDetailsViewMode = "grid"

          [nightLight]
          autoSchedule = true
          dayTemp = "6500"
          enabled = false
          forced = false
          manualSunrise = "06:30"
          manualSunset = "18:30"
          nightTemp = "4000"

          [nightlight]
          enabled = true

          [noctaliaPerformance]
          disableDesktopWidgets = true
          disableWallpaper = true

          [notifications]
          backgroundOpacity = 1
          clearDismissed = true
          criticalUrgencyDuration = 15
          density = "default"
          enableBatteryToast = true
          enableKeyboardLayoutToast = true
          enableMarkdown = false
          enableMediaToast = false
          enabled = true
          location = "top_right"
          lowUrgencyDuration = 3
          monitors = []
          normalUrgencyDuration = 8
          overlayLayer = true
          respectExpireTimeout = false

          	[notifications.saveToHistory]
          	critical = true
          	low = true
          	normal = true

          	[notifications.sounds]
          	criticalSoundFile = ""
          	enabled = false
          	excludedApps = "discord,firefox,chrome,chromium,edge"
          	lowSoundFile = ""
          	normalSoundFile = ""
          	separateSounds = false
          	volume = 0.5

          [osd]
          # autoHideMs = 2000
          # backgroundOpacity = 1
          enabled = true
          # enabledTypes = [ 0, 1, 2 ]
          # location = "top_right"
          monitors = []
          # overlayLayer = true

          [plugins]
          autoUpdate = false
          notifyUpdates = true

          [sessionMenu]
          countdownDuration = 10000
          enableCountdown = true
          largeButtonsLayout = "single-row"
          largeButtonsStyle = true
          position = "center"
          showHeader = true
          showKeybinds = true

              [[sessionMenu.powerOptions]]
              action = "lock"
              command = ""
              countdownEnabled = true
              enabled = true
              keybind = "1"

              [[sessionMenu.powerOptions]]
              action = "suspend"
              command = ""
              countdownEnabled = true
              enabled = true
              keybind = "2"

              [[sessionMenu.powerOptions]]
              action = "hibernate"
              command = ""
              countdownEnabled = true
              enabled = true
              keybind = "3"

              [[sessionMenu.powerOptions]]
              action = "reboot"
              command = ""
              countdownEnabled = true
              enabled = true
              keybind = "4"

              [[sessionMenu.powerOptions]]
              action = "logout"
              command = ""
              countdownEnabled = true
              enabled = true
              keybind = "5"

              [[sessionMenu.powerOptions]]
              action = "shutdown"
              command = ""
              countdownEnabled = true
              enabled = true
              keybind = "6"

              [[sessionMenu.powerOptions]]
              action = "rebootToUefi"
              command = ""
              countdownEnabled = true
              enabled = true
              keybind = "7"

              [[sessionMenu.powerOptions]]
              action = "userspaceReboot"
              command = ""
              countdownEnabled = true
              enabled = false
              keybind = ""

          [shell]
          font_family = "FiraCode Nerd Font"
          settings_show_advanced = true
          telemetry_enabled = false

              [shell.panel]
              control_center_placement = "floating"
              open_near_click_control_center = true

          [systemMonitor]
          batteryCriticalThreshold = 5
          batteryWarningThreshold = 20
          cpuCriticalThreshold = 90
          cpuWarningThreshold = 80
          criticalColor = ""
          diskAvailCriticalThreshold = 10
          diskAvailWarningThreshold = 20
          diskCriticalThreshold = 90
          diskWarningThreshold = 80
          enableDgpuMonitoring = false
          externalMonitor = "resources || missioncenter || jdsystemmonitor || corestats || system-monitoring-center || gnome-system-monitor || plasma-systemmonitor || mate-system-monitor || ukui-system-monitor || deepin-system-monitor || pantheon-system-monitor"
          gpuCriticalThreshold = 90
          gpuWarningThreshold = 80
          memCriticalThreshold = 90
          memWarningThreshold = 80
          swapCriticalThreshold = 90
          swapWarningThreshold = 80
          tempCriticalThreshold = 90
          tempWarningThreshold = 80
          useCustomColors = false
          warningColor = ""

          [templates]
          activeTemplates = []
          enableUserTheming = false

          [theme]
          source = "wallpaper"
          wallpaper_scheme = "m3-tonal-spot"

              [theme.templates]
              builtin_ids = [ "qt" ]
              community_ids = [ "yazi" ]

          [ui]
          boxBorderEnabled = false
          fontDefault = "Sans Serif"
          fontDefaultScale = 1
          fontFixed = "monospace"
          fontFixedScale = 1
          panelBackgroundOpacity = 0.93000000000000005
          panelsAttachedToBar = true
          scrollbarAlwaysVisible = true
          settingsPanelMode = "attached"
          settingsPanelSideBarCardStyle = false
          tooltipsEnabled = true
          translucentWidgets = false

          [wallpaper]
          # automationEnabled = false
          directory = "/home/dymdym/Pictures/Wallpapers"
          # enableMultiMonitorDirectories = false
          enabled = true
          # favorites = []
          # fillColor = "#000000"
          # fillMode = "crop"
          # hideWallpaperFilenames = false
          # linkLightAndDarkWallpapers = true
          # monitorDirectories = []
          # overviewBlur = 0.40000000000000002
          # overviewEnabled = false
          # overviewTint = 0.59999999999999998
          # panelPosition = "follow_bar"
          # randomIntervalSec = 300
          # setWallpaperOnAllMonitors = true
          # showHiddenFiles = false
          # skipStartupTransition = false
          # solidColor = "#1a1a2e"
          # sortOrder = "name"
          # transitionDuration = 1500
          # transitionEdgeSmoothness = 0.050000000000000003
          # transitionType = [ "fade", "disc", "stripes", "wipe", "pixelate", "honeycomb" ]
          # useOriginalImages = false
          # useSolidColor = false
          # useWallhaven = false
          # viewMode = "single"
          # wallhavenApiKey = ""
          # wallhavenCategories = "111"
          # wallhavenOrder = "desc"
          # wallhavenPurity = "100"
          # wallhavenQuery = ""
          # wallhavenRatios = ""
          # wallhavenResolutionHeight = ""
          # wallhavenResolutionMode = "atleast"
          # wallhavenResolutionWidth = ""
          # wallhavenSorting = "relevance"
          # wallpaperChangeMode = "random"

              [wallpaper.default]
              path = "/home/dymdym/Pictures/Wallpapers/disco.png"

              [wallpaper.last]
              path = "/home/dymdym/Pictures/Wallpapers/disco.png"

          [widget.battery]
          display_mode = "graphic"
          scale = 0.90000000000000013
          show_label = false

          [widget.brightness]
          show_label = false

          [widget.network]
          show_label = false

          [widget.tray]
          hidden = [ "blueman", "nm-applet" ]

          [widget.volume]
          show_label = false
        '');
      # ./config.toml;
      # lib.mkDefault (builtins.fromTOML
      #   (builtins.readFile ./config.toml));
    };
  };
}
