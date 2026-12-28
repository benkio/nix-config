{ config, pkgs, ... }:

let
  home = "/Users/${config.system.primaryUser}";
in
{
  benkio.profile = "work";

  imports = [
    ../../systemCommon/systemConfig.nix
    ./aerospace.nix
    ./homebrew.nix
    ./programs.nix
    ./services.nix
    ./work.nix
  ];

  system.primaryUser = "benkio";

  launchd.user.agents = {
    postgresql.serviceConfig = {
      StandardErrorPath = "${home}/postgres.error.log";
      StandardOutPath = "${home}/postgres.log";
    };

    bobPaintings = {
      serviceConfig = {
        ProgramArguments = [
          # System tools only: nix store paths change every generation and macOS
          # privacy permissions (TCC) are keyed by path, which stacks duplicate entries.
          "/bin/bash"
          "-lc"
          ''
            WALLPAPER_DIR="${home}/wallpapers"
            if [ ! -d "$WALLPAPER_DIR" ]; then
              echo "Wallpaper folder does not exist: $WALLPAPER_DIR"
              exit 1
            fi

            WALLPAPER_COUNT=$(/usr/bin/find -L "$WALLPAPER_DIR" -type f | /usr/bin/wc -l)
            echo "Wallpaper folder: $WALLPAPER_DIR"
            echo "Wallpaper file count: $WALLPAPER_COUNT"
            CLEAN=$(/usr/bin/find -L "$WALLPAPER_DIR" -type f | /usr/bin/sort -R | /usr/bin/head -n 1)
            if [ -n "$CLEAN" ]; then
              echo "Selected wallpaper: $CLEAN"
              /usr/bin/osascript -e "tell application \"System Events\" to tell every desktop to set picture to \"$CLEAN\""
            else
              echo "No wallpapers found in $WALLPAPER_DIR"
              exit 1
            fi
          ''
        ];
        RunAtLoad = true;
        StartInterval = 300;
        StandardErrorPath = "${home}/bob-wallpaper.error.log";
        StandardOutPath = "${home}/bob-wallpaper.log";
      };
    };

    cleanClip = {
      serviceConfig = {
        ProgramArguments = [
          "/usr/bin/open"
          "-a"
          "CleanClip"
        ];
        RunAtLoad = true;
      };
    };
  };

  system = {
    stateVersion = 6;
    defaults = {
      NSGlobalDomain = {
        AppleShowAllFiles = true;
        AppleInterfaceStyleSwitchesAutomatically = true;
        KeyRepeat = 1;
      };
      dock = {
        autohide = true;
        wvous-tr-corner = 10; # top right corner puts the display on sleep
      };
      finder.AppleShowAllFiles = true;

    };
  };

  # For flake-based activation from repo root:
  # $ darwin-rebuild switch --flake <repo>#macos
  environment.darwinConfig = "${home}/nix-config/MacOs/system/darwin-configuration.nix";

  nix.package = pkgs.nix;

  # Fix the user group because of a problem, if causes errors, try to remove it
  ids.gids.nixbld = 350;
}
