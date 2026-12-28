{
  config,
  pkgs,
  lib,
  ...
}:

{
  programs.emacs.enable = true;

  home.sessionVariables = {
    EDITOR = "emacs -nw";
    VISUAL = "emacsclient -c -n -a ''";
  };

  launchd.agents.emacs = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
    enable = true;
    config = {
      ProgramArguments = [
        # Stable path (copied by targets.darwin.copyApps) instead of the nix store path:
        # macOS privacy permissions (TCC) are keyed by path, so a store path would
        # create a new "Files & Folders" entry on every generation.
        "${config.home.homeDirectory}/Applications/Home Manager Apps/Emacs.app/Contents/MacOS/Emacs"
        "--fg-daemon"
      ];
      KeepAlive = true;
      ProcessType = "Interactive";
      RunAtLoad = true;
      StandardErrorPath = "${config.home.homeDirectory}/Library/Logs/emacs-daemon.error.log";
      StandardOutPath = "${config.home.homeDirectory}/Library/Logs/emacs-daemon.log";
    };
  };
}
