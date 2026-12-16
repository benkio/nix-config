{ ... }:
{
  services.aerospace = {
    enable = true;
    settings = {
      key-mapping.preset = "dvorak";
      default-root-container-layout = "accordion";
      after-startup-command = [ "workspace 4" ];
      gaps = {
        outer.left = 8;
        outer.bottom = 8;
        outer.top = 8;
        outer.right = 8;
      };
      mode.main.binding = {
        # Focus
        ctrl-alt-left = "focus left";
        ctrl-alt-down = "focus down";
        ctrl-alt-up = "focus up";
        ctrl-alt-right = "focus right";

        # Move
        ctrl-alt-shift-left = "move left";
        ctrl-alt-shift-down = "move down";
        ctrl-alt-shift-up = "move up";
        ctrl-alt-shift-right = "move right";

        ctrl-alt-1 = "workspace 1";
        ctrl-alt-2 = "workspace 2";
        ctrl-alt-3 = "workspace 3";
        ctrl-alt-4 = "workspace 4";
        ctrl-alt-5 = "workspace 5";
        ctrl-alt-6 = "workspace 6";
        ctrl-alt-7 = "workspace 7";
        ctrl-alt-8 = "workspace 8";
        ctrl-alt-9 = "workspace 9";
        ctrl-alt-shift-1 = "move-node-to-workspace 1";
        ctrl-alt-shift-2 = "move-node-to-workspace 2";
        ctrl-alt-shift-3 = "move-node-to-workspace 3";
        ctrl-alt-shift-4 = "move-node-to-workspace 4";
        ctrl-alt-shift-5 = "move-node-to-workspace 5";
        ctrl-alt-shift-6 = "move-node-to-workspace 6";
        ctrl-alt-shift-7 = "move-node-to-workspace 7";
        ctrl-alt-shift-8 = "move-node-to-workspace 8";
        ctrl-alt-shift-9 = "move-node-to-workspace 9";
        ctrl-alt-tab = "workspace-back-and-forth";

        ctrl-alt-period = "layout tiles horizontal vertical";
        ctrl-alt-comma = "layout accordion horizontal vertical";

        ctrl-alt-enter = "exec-and-forget ~/.nix-profile/bin/wezterm";
        ctrl-alt-e = "exec-and-forget open ~/";
        ctrl-alt-x = "exec-and-forget open \"https://www.google.com\"";
      };
      workspace-to-monitor-force-assignment = {
        "1" = "main";
        "2" = "main";
        "3" = "main";
        "4" = "main";
        "5" = [
          "secondary"
          "main"
        ];
        "6" = [
          "secondary"
          "main"
        ];
        "7" = [
          "secondary"
          "main"
        ];
        "8" = [
          "3"
          "main"
        ];
        "9" = [
          "3"
          "main"
        ];
      };
      on-window-detected = [
        {
          "if" = {
            app-id = "org.mozilla.firefox";
            window-title-regex-substring = "Picture-in-Picture";
          };
          run = "layout floating";
        }
        {
          "if" = {
            app-id = "org.mozilla.firefox";
            window-title-regex-substring = "Picture-in-Picture";
          };
          run = "layout floating";
        }
        {
          "if" = {
            app-id = "org.gnu.Emacs";
          };
          run = [
            "move-node-to-workspace 1"
            "fullscreen"
          ];
        }
        {
          "if" = {
            app-id = "org.mozilla.firefox";
          };
          run = [
            "move-node-to-workspace 2"
            "fullscreen"
          ];
        }
        {
          "if" = {
            app-id = "com.github.wez.wezterm";
          };
          run = [
            "move-node-to-workspace 3"
            "fullscreen"
          ];
        }
      ];
    };
  };
}
