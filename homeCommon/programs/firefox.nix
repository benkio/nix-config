{
  config,
  pkgs,
  lib,
  ...
}:

let
  nur =
    import
      (builtins.fetchGit {
        url = "https://github.com/nix-community/NUR";
        rev = "fb993e86121b76faf5dde868a2b8e2390e4035ca";
      })
      {
        nurpkgs = pkgs;
        pkgs = pkgs;
      };
in
{

  nixpkgs.config.packageOverrides = pkgs: {
    inherit nur;
  };

  # Stable path to the AriaNg web UI (store path changes on every update), used by the bookmark below.
  home.file.".local/share/ariang".source = "${pkgs.ariang}/share/ariang";

  programs.firefox = {
    enable = true;
    # Nixpkgs' wrapped firefox is not supported on Darwin; use the prebuilt binary there.
    package = if pkgs.stdenv.hostPlatform.isDarwin then pkgs.firefox-bin else pkgs.firefox;
    profiles.benkio = {
      id = 0;
      extensions.packages = with pkgs.nur.repos.rycee.firefox-addons; [
        aria2-integration
        bitwarden
        darkreader
        # gifs-for-github
        grammarly
        ublock-origin
        sponsorblock
        vimium
      ];
      search = {
        force = true;
        default = "google";
        order = [
          "google"
        ];
        engines = {
          google.metaData.alias = "@g";
          google-maps = {
            name = "Google Maps";
            urls = [
              {
                template = "https://www.google.com/maps/search/";
                params = [
                  {
                    name = "api";
                    value = "1";
                  }
                  {
                    name = "query";
                    value = "{searchTerms}";
                  }
                ];
              }
            ];
            definedAliases = [ "@map" ];
          };
          youtube = {
            name = "Youtube";
            urls = [
              {
                template = "https://www.youtube.com/results";
                params = [
                  {
                    name = "search_query";
                    value = "{searchTerms}";
                  }
                ];
              }
            ];
            definedAliases = [ "@yt" ];
          };
          nix-packages = {
            name = "Nix Packages";
            urls = [
              {
                template = "https://search.nixos.org/packages";
                params = [
                  {
                    name = "type";
                    value = "packages";
                  }
                  {
                    name = "query";
                    value = "{searchTerms}";
                  }
                ];
              }
            ];
            icon = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
            definedAliases = [ "@np" ];
          };
          hoogle = {
            name = "Hoogle";
            urls = [
              {
                template = "https://hoogle.haskell.org/";
                params = [
                  {
                    name = "hoogle";
                    value = "{searchTerms}";
                  }
                ];
              }
            ];
            definedAliases = [ "@hg" ];
          };
          invidious = {
            name = "Invidious";
            urls = [

              {
                template = "https://inv.nadeko.net/search";
                params = [
                  {
                    name = "q";
                    value = "{searchTerms}";
                  }
                ];
              }
              {
                template = "https://invidious.nerdvpn.de/search";
                params = [
                  {
                    name = "q";
                    value = "{searchTerms}";
                  }
                ];
              }
              {
                template = "https://invidious.f5.si/search";
                params = [
                  {
                    name = "q";
                    value = "{searchTerms}";
                  }
                ];
              }
              {
                template = "https://yewtu.be/search";
                params = [
                  {
                    name = "q";
                    value = "{searchTerms}";
                  }
                ];
              }
            ];
            definedAliases = [ "@iv" ];
          };
          piratebay = {
            name = "Pirate Bay";
            urls = [
              {
                template = "https://unblocked.knaben.info/thepiratebay.php";
                params = [
                  {
                    name = "q";
                    value = "{searchTerms}";
                  }
                ];
              }
            ];
            definedAliases = [ "@pb" ];
          };
          wikipedia = {
            name = "Wikipedia";
            urls = [
              {
                template = "https://en.wikipedia.org/w/index.php";
                params = [
                  {
                    name = "search";
                    value = "{searchTerms}";
                  }
                ];
              }
            ];
            definedAliases = [ "@wiki" ];
          };
          jisho = {
            name = "Jisho";
            urls = [
              {
                template = "https://jisho.org/search/{searchTerms}";
              }
            ];
            definedAliases = [ "@ji" ];
          };
        };
      };
      bookmarks = {
        force = true;
        settings = [
          {
            name = "Bookmarks Toolbar";
            toolbar = true;
            bookmarks = [

              {
                name = "Music";
                bookmarks = [

                  {
                    name = "Hacklily - Lilipond Editor";
                    url = "https://www.hacklily.org/";
                  }

                  {
                    name = "Pitch and Speed (Tempo) converter";
                    url = "http://www.conversion-tool.com/pitch";
                  }

                  {
                    name = "Transposr.com";
                    url = "https://transposr.com/songs/new";
                  }

                  {
                    name = "Metronome";
                    url = "https://www.virtualsheetmusic.com/metronome/";
                  }

                  {
                    name = "Guitar Tuner";
                    url = "https://yousician.com/guitartuna";
                  }

                  {
                    name = "LALAL.AI";
                    url = "https://www.lalal.ai/";
                  }

                  {
                    name = "FastStrings";
                    url = "http://faststrings.com/";
                  }

                  {
                    name = "Guitar Interactive - The Worlds' No.1 Free Digital Guitar Magazine";
                    url = "https://www.guitarinteractivemagazine.com/";
                  }

                  {
                    name = "Every Noise at Once - Music Genres Organized";
                    url = "https://everynoise.com/engenremap.html";
                  }

                  {
                    name = "Music Map - Discover Music Through Similar Artist";
                    url = "https://www.music-map.com/";
                  }
                ];
              }

              {
                name = "Dev Tools";
                bookmarks = [

                  {
                    name = "Hyperpolyglot";
                    url = "http://hyperpolyglot.org/";
                  }

                  {
                    name = "DevDocs - Multi language documentation search engine";
                    url = "https://devdocs.io/";
                  }

                  {
                    name = "Hematype - Blood programming language documentation";
                    url = "https://coordinate-cat.github.io/hematype/";
                  }

                  {
                    name = "Excuses For Lazy Coders";
                    url = "http://programmerexcuses.com/";
                  }

                  {
                    name = "Internet Speed Test | Fast.com";
                    url = "https://fast.com/";
                  }

                  {
                    name = "Nix Versioning - Super useful to install the specific version you need";
                    url = "https://lazamar.co.uk/nix-versions/";
                  }

                  {
                    name = "FlakeHub - Where to find independent nix flakes";
                    url = "https://flakehub.com/";
                  }
                ];
              }

              {
                name = "Downloads";
                bookmarks = [

                  {
                    name = "AriaNg - aria2 Web UI";
                    url = "file://${config.home.homeDirectory}/.local/share/ariang/index.html";
                  }

                  {
                    name = "Pirate Bay";
                    url = "https://unblocked.knaben.info/thepiratebay.php";
                  }

                  {
                    name = "xdcc.eu";
                    url = "https://www.xdcc.eu";
                  }

                  {
                    name = "Shadow Libraries";
                    url = "https://shadowlibraries.github.io/";
                  }

                  {
                    name = "FMHY - freemediaheckyeah The largest collection of free stuff on the internet!";
                    url = "https://fmhy.net/";
                  }
                ];
              }

              {
                name = "Educational";
                bookmarks = [

                  {
                    name = "Wiki Gatcha - Wikipedia Pokemon Cards";
                    url = "https://wikigacha.com";
                  }
                ];
              }

              {
                name = "Cloud Storage";
                bookmarks = [

                  {
                    name = "TgStorage";
                    url = "https://tgstorage.com/app";
                  }

                ];
              }

              {
                name = "Japanese";
                bookmarks = [

                  {
                    name = "Jisho - Japanese Dictionary";
                    url = "https://flat.io/";
                  }

                  {
                    name = "TTSHub - Text to Speech";
                    url = "https://ttshub.net/";
                  }

                  {
                    name = "Anki Web - Space Repetition Deck Cards";
                    url = "https://ankiweb.net";
                  }
                ];
              }

              {
                name = "sBots";
                bookmarks = [

                  {
                    name = "Graphana";
                    url = "https://glowingdate3125.grafana.net/d/be4zdbd/sbots-alerts-overview?from=now-30m&to=now&timezone=browser";
                  }

                  {
                    name = "Gemini Usage";
                    url = "https://aistudio.google.com/usage?project=gen-lang-client-0825166027&timeRange=last-hour";
                  }

                  {
                    name = "Openrouter Usage";
                    url = "https://openrouter.ai/workspaces/default/activity?from=2026-11-28T14:15:15.991Z&to=2026-11-29T14:15:15.991Z";
                  }
                ];
              }

              {
                name = "Travel";
                bookmarks = [

                  {
                    name = "Flight list Search Engine";
                    url = "https://www.flightlist.io/";
                  }

                ];
              }
              {
                name = "Feed & Organization";
                bookmarks = [

                  {
                    name = "FreshRSS";
                    url = "https://feed.rssreader.eu/";
                  }

                  {
                    name = "Organice";
                    url = "https://organice.200ok.ch/files";
                  }
                ];
              }
            ];
          }
        ];
      };
      settings = {
        "browser.startup.homepage" = "https://wikigacha.com";
        "browser.newtabpage.pinned" = [
          {
            title = "Google Calendar";
            url = "https://calendar.google.com/calendar/u/0/r/month";
          }
          {
            title = "Gmail";
            url = "https://mail.google.com/mail/u/0/#inbox";
          }
          {
            title = "Fresh RSS";
            url = "https://reader.websitemachine.nl/i/?a=normal&get=f_89";
          }
        ];
      };
    };
  };
}
